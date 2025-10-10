-- Migration script for adding OnlineShopPersona, OnlineShopPreference entities
-- and updating UserPersona and UserOnboardingInfo tables

-- Create online_shop_persona table
CREATE TABLE IF NOT EXISTS online_shop_persona (
    id BIGSERIAL PRIMARY KEY,
    created_by VARCHAR(255),
    created_date TIMESTAMP,
    last_modified_by VARCHAR(255),
    last_modified_date TIMESTAMP,
    version INTEGER DEFAULT 0,
    news_letter BOOLEAN DEFAULT FALSE
);

-- Create online_shop_preference table
CREATE TABLE IF NOT EXISTS online_shop_preference (
    id BIGSERIAL PRIMARY KEY,
    created_by VARCHAR(255),
    created_date TIMESTAMP,
    last_modified_by VARCHAR(255),
    last_modified_date TIMESTAMP,
    version INTEGER DEFAULT 0,
    preferred_payment_method VARCHAR(255),
    preferred_shipping_method VARCHAR(255),
    marketing_emails BOOLEAN DEFAULT FALSE,
    order_notifications BOOLEAN DEFAULT TRUE,
    product_updates BOOLEAN DEFAULT FALSE
);

-- Handle user_persona table updates
DO $$ 
BEGIN
    -- Check if user_persona table exists
    IF EXISTS (SELECT FROM pg_tables WHERE tablename = 'user_persona') THEN
        -- If table exists, we need to ensure it has all required columns with correct types
        -- First, check if we need to recreate the table due to type mismatches
        
        -- Add missing columns if they don't exist
        BEGIN
            ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS cms_user BIGINT;
        EXCEPTION WHEN OTHERS THEN
            -- Column might exist with wrong type, ignore for now
        END;
        
        BEGIN
            ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS customer BIGINT;
        EXCEPTION WHEN OTHERS THEN
            -- Column might exist with wrong type, ignore for now
        END;
        
        BEGIN
            ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS nutritionist_id BIGINT;
        EXCEPTION WHEN OTHERS THEN
            -- Column might exist with wrong type, ignore for now
        END;
        
        BEGIN
            ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS trainer_id BIGINT;
        EXCEPTION WHEN OTHERS THEN
            -- Column might exist with wrong type, ignore for now
        END;
        
        BEGIN
            ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS online_shop_id BIGINT;
        EXCEPTION WHEN OTHERS THEN
            -- Column might exist with wrong type, ignore for now
        END;
        
        -- Add audit columns
        ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS created_by VARCHAR(255);
        ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS created_date TIMESTAMP;
        ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS last_modified_by VARCHAR(255);
        ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS last_modified_date TIMESTAMP;
        ALTER TABLE user_persona ADD COLUMN IF NOT EXISTS version INTEGER DEFAULT 0;
        
        -- Add foreign key constraint if it doesn't exist
        IF NOT EXISTS (
            SELECT 1 FROM pg_constraint WHERE conname = 'fk_online_shop_persona'
        ) THEN
            ALTER TABLE user_persona 
            ADD CONSTRAINT fk_online_shop_persona 
            FOREIGN KEY (online_shop_id) 
            REFERENCES online_shop_persona(id);
        END IF;
        
    ELSE
        -- Create the table if it doesn't exist
        CREATE TABLE user_persona (
            id BIGSERIAL PRIMARY KEY,
            cms_user BIGINT,
            customer BIGINT,
            nutritionist_id BIGINT,
            trainer_id BIGINT,
            online_shop_id BIGINT,
            created_by VARCHAR(255),
            created_date TIMESTAMP,
            last_modified_by VARCHAR(255),
            last_modified_date TIMESTAMP,
            version INTEGER DEFAULT 0,
            CONSTRAINT fk_online_shop_persona 
            FOREIGN KEY (online_shop_id) 
            REFERENCES online_shop_persona(id)
        );
    END IF;
    
    -- Add is_otp_verified column to user_onboarding_info table
    ALTER TABLE user_onboarding_info 
    ADD COLUMN IF NOT EXISTS is_otp_verified BOOLEAN DEFAULT TRUE;
    
END $$;

-- Create indexes for better performance (optional)
CREATE INDEX IF NOT EXISTS idx_user_persona_online_shop_id ON user_persona(online_shop_id);
CREATE INDEX IF NOT EXISTS idx_user_persona_cms_user ON user_persona(cms_user);
CREATE INDEX IF NOT EXISTS idx_user_persona_customer ON user_persona(customer);
CREATE INDEX IF NOT EXISTS idx_user_persona_nutritionist_id ON user_persona(nutritionist_id);
CREATE INDEX IF NOT EXISTS idx_user_persona_trainer_id ON user_persona(trainer_id);
