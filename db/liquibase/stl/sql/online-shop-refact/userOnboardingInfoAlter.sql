-- Add is_otp_verified column to user_onboarding_info table
    ALTER TABLE user_onboarding_info
    ADD COLUMN IF NOT EXISTS is_otp_verified BOOLEAN DEFAULT TRUE;