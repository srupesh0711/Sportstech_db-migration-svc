

CREATE TABLE IF NOT EXISTS os_redirect_rule (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_code    VARCHAR(10)     NOT NULL,
    from_path       VARCHAR(500)    NOT NULL,
    to_path         VARCHAR(500)    NOT NULL,
    redirect_code   VARCHAR(3)      NOT NULL DEFAULT '301',
    is_active       BOOLEAN         DEFAULT TRUE,
    created_date    TIMESTAMP       DEFAULT NOW(),
    last_modified_date TIMESTAMP    DEFAULT NOW(),
    created_by      VARCHAR(255)    DEFAULT 'system',
    last_modified_by VARCHAR(255)   DEFAULT 'system',
    CONSTRAINT uk_os_redirect_rule_country_from UNIQUE (country_code, from_path)
);

CREATE INDEX IF NOT EXISTS idx_os_redirect_rule_country ON os_redirect_rule (country_code);
CREATE INDEX IF NOT EXISTS idx_os_redirect_rule_active ON os_redirect_rule (is_active);
CREATE INDEX IF NOT EXISTS idx_os_redirect_rule_country_active ON os_redirect_rule (country_code, is_active);

