

CREATE TABLE IF NOT EXISTS os_vat_config (
    id              BIGSERIAL       PRIMARY KEY,
    country_code    VARCHAR(10)     NOT NULL,
    country_name    VARCHAR(100),
    standard_rate   DECIMAL(5,2)    NOT NULL,       
    reduced_rate    DECIMAL(5,2),                    
    rate_fraction   DECIMAL(6,4)    NOT NULL,        
    tax_type        VARCHAR(50)     DEFAULT 'VAT',   
    is_active       BOOLEAN         DEFAULT TRUE,
    created_date    TIMESTAMP       DEFAULT NOW(),
    last_modified_date TIMESTAMP    DEFAULT NOW(),
    created_by      VARCHAR(255)    DEFAULT 'system',
    last_modified_by VARCHAR(255)   DEFAULT 'system',
    CONSTRAINT uk_os_vat_config_country UNIQUE (country_code)
);

CREATE INDEX IF NOT EXISTS idx_os_vat_config_country ON os_vat_config (country_code);
CREATE INDEX IF NOT EXISTS idx_os_vat_config_active ON os_vat_config (is_active);



INSERT INTO os_vat_config (country_code, country_name, standard_rate, reduced_rate, rate_fraction, tax_type, is_active)
VALUES
    ('DE', 'Germany',        19.00,  7.00,  0.1900, 'VAT', TRUE),
    ('AT', 'Austria',        20.00, 10.00,  0.2000, 'VAT', TRUE),
    ('FR', 'France',         20.00,  5.50,  0.2000, 'VAT', TRUE),
    ('IT', 'Italy',          22.00, 10.00,  0.2200, 'VAT', TRUE),
    ('ES', 'Spain',          21.00, 10.00,  0.2100, 'VAT', TRUE),
    ('NL', 'Netherlands',    21.00,  9.00,  0.2100, 'VAT', TRUE),
    ('BE', 'Belgium',        21.00,  6.00,  0.2100, 'VAT', TRUE),
    ('CH', 'Switzerland',     7.70,  2.50,  0.0770, 'VAT', TRUE),
    ('GB', 'United Kingdom', 20.00,  5.00,  0.2000, 'VAT', TRUE),
    ('SG', 'Singapore',       9.00,  NULL,  0.0900, 'GST', TRUE),
    ('US', 'United States',   8.00,  NULL,  0.0800, 'Sales Tax', TRUE),
    ('PL', 'Poland',         23.00,  8.00,  0.2300, 'VAT', TRUE),
    ('SE', 'Sweden',         25.00, 12.00,  0.2500, 'VAT', TRUE),
    ('DK', 'Denmark',        25.00,  NULL,  0.2500, 'VAT', TRUE),
    ('FI', 'Finland',        24.00, 14.00,  0.2400, 'VAT', TRUE),
    ('PT', 'Portugal',       23.00,  6.00,  0.2300, 'VAT', TRUE),
    ('IE', 'Ireland',        23.00, 13.50,  0.2300, 'VAT', TRUE),
    ('CZ', 'Czech Republic', 21.00, 12.00,  0.2100, 'VAT', TRUE),
    ('LU', 'Luxembourg',     17.00,  8.00,  0.1700, 'VAT', TRUE)
ON CONFLICT (country_code) DO NOTHING;
