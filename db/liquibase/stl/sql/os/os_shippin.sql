
CREATE TABLE IF NOT EXISTS os_shipping_type (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    display_name VARCHAR(255) NOT NULL,
    description VARCHAR(500),
    plenty_variation_id BIGINT,
    country VARCHAR(10),
    sort_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    min_delivery_days INT DEFAULT 3,
    max_delivery_days INT DEFAULT 7,
    service_level VARCHAR(50) DEFAULT 'STANDARD',
    is_premium BOOLEAN DEFAULT FALSE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(255),
    updated_by VARCHAR(255)
);

CREATE INDEX IF NOT EXISTS idx_os_shipping_type_code ON os_shipping_type(code);
CREATE INDEX IF NOT EXISTS idx_os_shipping_type_country ON os_shipping_type(country);
CREATE INDEX IF NOT EXISTS idx_os_shipping_type_active ON os_shipping_type(is_active);


INSERT INTO os_shipping_type (code, display_name, description, plenty_variation_id, sort_order, is_active, min_delivery_days, max_delivery_days, service_level, is_premium) VALUES
('STANDARD', 'Standard Lieferung', 'Standard shipping delivery', NULL, 1, TRUE, 3, 7, 'STANDARD', FALSE),
('DELIVERY_TO_LOCATION', 'Lieferung an den gewünschten Aufstellort', 'Delivery to desired location', 18990, 2, TRUE, 2, 5, 'PREMIUM', TRUE),
('ASSEMBLY_AT_LOCATION', 'Aufbau am Wunschort', 'Assembly at desired location', 20931, 3, TRUE, 2, 5, 'PREMIUM', TRUE),
('EXPRESS_DPD', 'Expresslieferung DPD', 'Express delivery via DPD', 20930, 4, TRUE, 1, 2, 'EXPRESS', TRUE),
('PREMIUM', 'Premium Delivery', 'Premium delivery service (legacy)', NULL, 5, FALSE, 2, 3, 'PREMIUM', TRUE),
('EXPRESS', 'Express Delivery', 'Express delivery service (legacy)', NULL, 6, FALSE, 1, 2, 'EXPRESS', TRUE)
ON CONFLICT (code) DO NOTHING;


DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'os_sku_shipping_option' 
        AND column_name = 'shipping_type_id'
    ) THEN
        ALTER TABLE os_sku_shipping_option ADD COLUMN shipping_type_id BIGINT;
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.table_constraints 
        WHERE table_name = 'os_sku_shipping_option' 
        AND constraint_name = 'fk_shipping_option_type'
    ) THEN
        ALTER TABLE os_sku_shipping_option 
        ADD CONSTRAINT fk_shipping_option_type 
        FOREIGN KEY (shipping_type_id) REFERENCES os_shipping_type(id);
    END IF;
END $$;


UPDATE os_sku_shipping_option sso
SET shipping_type_id = st.id
FROM os_shipping_type st
WHERE st.code = sso.shipping_type
  AND sso.shipping_type IS NOT NULL 
  AND sso.shipping_type_id IS NULL;
