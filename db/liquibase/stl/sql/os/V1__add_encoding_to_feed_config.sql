-- Add encoding column to feed_config table
ALTER TABLE feed_config 
ADD COLUMN IF NOT EXISTS encoding VARCHAR(20) DEFAULT 'UTF-8';

-- Update existing records to have UTF-8 encoding
UPDATE feed_config 
SET encoding = 'UTF-8' 
WHERE encoding IS NULL;

-- Add comment to the column
COMMENT ON COLUMN feed_config.encoding IS 'Character encoding for feed generation (e.g., UTF-8, ISO-8859-1, UTF-16)';
