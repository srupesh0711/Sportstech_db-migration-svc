-- Create a sequence for the table
CREATE SEQUENCE IF NOT EXISTS os_order_plenty_market_mapping_id_seq;

-- Set the sequence as default for the id column
ALTER TABLE os_order_plenty_market_mapping 
ALTER COLUMN id SET DEFAULT nextval('os_order_plenty_market_mapping_id_seq');

-- Set sequence ownership (optional but recommended)
ALTER SEQUENCE os_order_plenty_market_mapping_id_seq OWNED BY os_order_plenty_market_mapping.id;