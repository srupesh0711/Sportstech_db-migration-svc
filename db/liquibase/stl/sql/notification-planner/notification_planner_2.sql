-- flatten_user_onboarding.sql
-- Query to flatten user_onboarding_info data by user_id into a single row
DROP MATERIALIZED VIEW IF EXISTS np_view_target_audience_data_materialized;
DROP VIEW IF EXISTS np_view_target_audience_data;
DROP VIEW IF EXISTS np_view_user_last_activity;
DROP VIEW IF EXISTS np_view_flattened_onboarding_info;

CREATE OR REPLACE VIEW np_view_flattened_onboarding_info AS (
	WITH ranked_records AS (
	    SELECT
	        user_id,
	        onboarded_email,
	        CASE WHEN country_code IS NOT NULL AND LENGTH(country_code) = 2 THEN country_code ELSE NULL END AS country_code,
	        phone_code,
	        phone,
	        sign_up_type,
	        registration_date,
	        -- For earliest email
	        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY 
	            CASE WHEN onboarded_email IS NOT NULL THEN 0 ELSE 1 END,
	            registration_date ASC) AS email_rank,
	        -- For latest country code
	        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY 
	            CASE WHEN country_code IS NOT NULL AND LENGTH(country_code) = 2 THEN 0 ELSE 1 END,
	            registration_date DESC) AS country_rank,
	        -- For phone data (prioritizing PHONE sign_up_type)
	        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY 
	            CASE WHEN sign_up_type = 'PHONE' THEN 0 ELSE 1 END,
	            registration_date ASC) AS phone_rank
	    FROM user_onboarding_info
	)
	SELECT
	    user_id,
	    -- Earliest email
	    MAX(CASE WHEN email_rank = 1 THEN onboarded_email END) AS email,
	    -- Latest valid country code
	    MAX(CASE WHEN country_rank = 1 THEN country_code END) AS country_code,
	    -- Phone data (prioritizing PHONE sign_up_type)
	    MAX(CASE WHEN phone_rank = 1 THEN phone_code END) AS phone_code,
	    MAX(CASE WHEN phone_rank = 1 THEN phone END) AS phone
	FROM ranked_records
	GROUP BY user_id
);

-- Optimized covering index for the simplified query
CREATE INDEX IF NOT EXISTS idx_user_onboarding_optimized ON user_onboarding_info(
    user_id,
    sign_up_type,
    registration_date,
    onboarded_email,
    country_code,
    phone_code,
    phone
);

-- Keep the essential base indexes
CREATE INDEX IF NOT EXISTS idx_user_onboarding_user_id ON user_onboarding_info(user_id);
CREATE INDEX IF NOT EXISTS idx_user_onboarding_user_reg_date ON user_onboarding_info(user_id, registration_date);

-- user_view_optimizations.sql
-- Comprehensive optimizations for the user view query

-- =============================================
-- PART 1: INDEX OPTIMIZATIONS
-- =============================================

-- Primary table indexes
CREATE INDEX IF NOT EXISTS idx_users_user_preference_id ON users(user_preference_id);

-- User preference indexes
CREATE INDEX IF NOT EXISTS idx_user_preference_language ON user_preference(language);

-- Subscription indexes
CREATE INDEX IF NOT EXISTS idx_subscription_user_id_status ON subscription(user_id, status);
CREATE INDEX IF NOT EXISTS idx_subscription_plan_id ON subscription(subscription_plan_id);
CREATE INDEX IF NOT EXISTS idx_subscription_billing_cycle ON subscription(billing_cycle);

-- User activity indexes
CREATE INDEX IF NOT EXISTS idx_user_activity_user_id ON user_activity(user_id);
CREATE INDEX IF NOT EXISTS idx_user_activity_last_activity_time ON user_activity(user_id, last_activity_time);

-- User onboarding info indexes - already created in previous steps
-- These support the flattened_onboarding_info view
CREATE INDEX IF NOT EXISTS idx_user_onboarding_email_date ON user_onboarding_info(user_id, (onboarded_email IS NOT NULL), registration_date);
CREATE INDEX IF NOT EXISTS idx_user_onboarding_country_date ON user_onboarding_info(user_id, country_code, registration_date DESC);
CREATE INDEX IF NOT EXISTS idx_user_onboarding_phone ON user_onboarding_info(user_id, sign_up_type, registration_date);

-- =============================================
-- PART 2: OPTIMIZED QUERY
-- =============================================

-- Create an optimized view that pre-calculates the last activity time
-- This eliminates the subquery in the main view
CREATE OR REPLACE VIEW np_view_user_last_activity AS
SELECT 
    user_id, 
    MAX(last_activity_time) AS last_activity_time,
    EXTRACT(DAY FROM NOW() - MAX(last_activity_time)) AS days_since_last_active
FROM user_activity
GROUP BY user_id;

-- Create the optimized user view
CREATE OR REPLACE VIEW np_view_target_audience_data AS
SELECT
    ROW_NUMBER() OVER (ORDER BY u.id) AS synthetic_id,
    u.id AS user_id,
    u.name,
    foi.email,
    foi.phone_code,
    foi.phone,
    ft.token AS device_token,
    u.gender,
    date_part('year', age(u.dob)) AS age,
    ua.client AS app,
    COALESCE(up.language, 'de') AS language,
    foi.country_code AS country,
    COALESCE(sp.type, 'FREEMIUM') AS subscription_plan,
    s.billing_cycle,
    ula.days_since_last_active AS last_active
FROM 
    users u
    LEFT JOIN user_preference up ON u.user_preference_id = up.id
    LEFT JOIN np_view_user_last_activity ula ON ula.user_id = u.id
    LEFT JOIN user_activity ua ON ua.user_id = u.id AND ua.last_activity_time = ula.last_activity_time
    LEFT JOIN firebase_token ft ON ft.user_activity_id = ua.id
    LEFT JOIN np_view_flattened_onboarding_info foi ON foi.user_id = u.id
    LEFT JOIN subscription s ON s.user_id = u.id AND s.status = 'ACTIVE'
    LEFT JOIN subscription_plan sp ON s.subscription_plan_id = sp.id;

-- =============================================
-- PART 3: MATERIALIZED VIEW OPTION
-- =============================================

-- For heavy read workloads, consider using a materialized view
-- This will cache the results and significantly improve read performance
-- Note: You'll need to refresh this view when data changes
CREATE MATERIALIZED VIEW IF NOT EXISTS np_view_target_audience_data_materialized AS
SELECT
    ROW_NUMBER() OVER (ORDER BY u.id) AS synthetic_id,
    u.id AS user_id,
    u.name,
    foi.email,
    foi.phone_code,
    foi.phone,
    ft.token AS device_token,
    u.gender,
    date_part('year', age(u.dob)) AS age,
    ua.client AS app,
    COALESCE(up.language, 'de') AS language,
    foi.country_code AS country,
    COALESCE(sp.type, 'FREEMIUM') AS subscription_plan,
    s.billing_cycle,
    EXTRACT(DAY FROM NOW() - ula.last_activity_time) AS last_active
FROM 
    users u
    LEFT JOIN user_preference up ON u.user_preference_id = up.id
    LEFT JOIN np_view_user_last_activity ula ON ula.user_id = u.id
    LEFT JOIN user_activity ua ON ua.user_id = u.id AND ua.last_activity_time = ula.last_activity_time
    LEFT JOIN firebase_token ft ON ft.user_activity_id = ua.id
    LEFT JOIN np_view_flattened_onboarding_info foi ON foi.user_id = u.id
    LEFT JOIN subscription s ON s.user_id = u.id AND s.status = 'ACTIVE'
    LEFT JOIN subscription_plan sp ON s.subscription_plan_id = sp.id;

-- Create index on the materialized view for faster lookups
CREATE INDEX IF NOT EXISTS idx_materialized_user_view_user_id ON np_view_target_audience_data_materialized(user_id);

SELECT * FROM np_view_target_audience_data_materialized;

-- =============================================
-- PART 4: REFRESH FUNCTION
-- =============================================

-- Create a function to refresh the materialized view
CREATE OR REPLACE FUNCTION refresh_user_view()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW CONCURRENTLY np_view_target_audience_data_materialized;
END;
$$ LANGUAGE plpgsql;

-- CREATE EXTENSION IF NOT EXISTS pg_cron; RDS Configuration Required
    -- Query 1 ERROR at Line 1: : ERROR:  can only create extension in database postgres
    -- DETAIL:  Jobs must be scheduled from the database configured in cron.database_name, since the pg_cron background worker reads job descriptions from this database.
    -- HINT:  Add cron.database_name = 'sportstech' in postgresql.conf to use the current database.
    -- CONTEXT:  PL/pgSQL function inline_code_block line 4 at RAISE

-- Example of scheduling the refresh (requires pg_cron extension)
-- COMMENT OUT if pg_cron is not available
-- SELECT cron.schedule('0 */6 * * *', 'SELECT refresh_user_view()');

-- =============================================
-- PART 5: EXPLANATION OF OPTIMIZATIONS
-- =============================================

/*
OPTIMIZATION EXPLANATION:

1. INDEXES:
   - Created indexes on all join columns to speed up join operations
   - Added composite indexes for filtered conditions (e.g., subscription status)
   - Created indexes on frequently queried columns

2. QUERY OPTIMIZATIONS:
   - Eliminated the subquery by creating a pre-calculated view for last activity
   - Optimized the join order to start with the main table (users)
   - Used explicit join conditions to improve query planning
   - Pre-calculated the days_since_last_active to avoid repeated calculations

3. MATERIALIZED VIEW:
   - Created a materialized view option for heavy read workloads
   - Added a refresh function that can be scheduled
   - Added an index on the materialized view for faster lookups

4. PERFORMANCE IMPROVEMENTS:
   - Reduced I/O by eliminating the subquery
   - Improved join efficiency with proper indexes
   - Cached results for faster reads with materialized view
   - Pre-calculated derived values to reduce CPU usage

USAGE RECOMMENDATIONS:
   - For real-time data: Use the optimized_user_view
   - For reporting/analytics: Use the materialized_user_view
   - Schedule refreshes based on your data update frequency
   - Monitor query performance and adjust indexes as needed
*/
