DROP VIEW IF EXISTS np_view_target_audience_data;
-- Create the optimized user view
CREATE OR REPLACE VIEW np_view_target_audience_data AS
SELECT
    ROW_NUMBER() OVER (ORDER BY u.id) AS id,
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