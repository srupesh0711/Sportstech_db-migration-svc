--liquibase formatted sql

--changeset sportstech:1.13.1
--comment: Create os_property_key table for property keys (delivery, warranty, etc.)
CREATE TABLE os_property_key (
    id BIGINT NOT NULL,
    key_code VARCHAR(100) NOT NULL UNIQUE,
    display_order INTEGER DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(255),
    last_modified_by VARCHAR(255),
    CONSTRAINT pk_os_property_key PRIMARY KEY (id)
);

-- Create sequence for os_property_key
CREATE SEQUENCE os_property_key_id_seq START WITH 1 INCREMENT BY 1;

CREATE INDEX idx_os_property_key_key_code ON os_property_key(key_code);
CREATE INDEX idx_os_property_key_display_order ON os_property_key(display_order);

--rollback DROP TABLE os_property_key;

--changeset sportstech:1.13.2
--comment: Create os_property_value table for property values (1 day delivery, 2 day delivery, etc.)
CREATE TABLE os_property_value (
    id BIGINT NOT NULL,
    property_key_id BIGINT NOT NULL,
    value_code VARCHAR(100) NOT NULL,
    display_order INTEGER DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(255),
    last_modified_by VARCHAR(255),
    CONSTRAINT pk_os_property_value PRIMARY KEY (id),
    CONSTRAINT fk_property_value_key FOREIGN KEY (property_key_id) REFERENCES os_property_key(id) ON DELETE CASCADE
);

-- Create sequence for os_property_value
CREATE SEQUENCE os_property_value_id_seq START WITH 1 INCREMENT BY 1;

CREATE INDEX idx_os_property_value_key_id ON os_property_value(property_key_id);
CREATE INDEX idx_os_property_value_code ON os_property_value(value_code);
CREATE INDEX idx_os_property_value_display_order ON os_property_value(display_order);
CREATE UNIQUE INDEX idx_os_property_value_key_value ON os_property_value(property_key_id, value_code);

--rollback DROP TABLE os_property_value;

--changeset sportstech:1.13.3
--comment: Create os_sku_property table for SKU-property mappings
CREATE TABLE os_sku_property (
    id BIGINT NOT NULL,
    sku_id BIGINT NOT NULL,
    property_key_id BIGINT NOT NULL,
    property_value_id BIGINT NOT NULL,
    visible_in_filter BOOLEAN DEFAULT FALSE,
    visible_in_technical_data BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(255),
    last_modified_by VARCHAR(255),
    CONSTRAINT pk_os_sku_property PRIMARY KEY (id),
    CONSTRAINT fk_sku_property_sku FOREIGN KEY (sku_id) REFERENCES os_sku(id) ON DELETE CASCADE,
    CONSTRAINT fk_sku_property_key FOREIGN KEY (property_key_id) REFERENCES os_property_key(id) ON DELETE CASCADE,
    CONSTRAINT fk_sku_property_value FOREIGN KEY (property_value_id) REFERENCES os_property_value(id) ON DELETE CASCADE
);

-- Create sequence for os_sku_property
CREATE SEQUENCE os_sku_property_id_seq START WITH 1 INCREMENT BY 1;

CREATE INDEX idx_os_sku_property_sku_id ON os_sku_property(sku_id);
CREATE INDEX idx_os_sku_property_key_id ON os_sku_property(property_key_id);
CREATE INDEX idx_os_sku_property_value_id ON os_sku_property(property_value_id);
CREATE INDEX idx_os_sku_property_filter ON os_sku_property(visible_in_filter);
CREATE INDEX idx_os_sku_property_tech_data ON os_sku_property(visible_in_technical_data);
CREATE INDEX idx_os_sku_property_display_order ON os_sku_property(display_order);
CREATE UNIQUE INDEX idx_os_sku_property_sku_key ON os_sku_property(sku_id, property_key_id);

--rollback DROP TABLE os_sku_property;

--changeset sportstech:1.13.4
--comment: Create translation tables for property key names
CREATE TABLE os_prop_key_name_tln (
    property_key_id BIGINT NOT NULL,
    translation_id BIGINT NOT NULL UNIQUE,
    PRIMARY KEY (property_key_id, translation_id),
    CONSTRAINT fk_prop_key_name_property FOREIGN KEY (property_key_id) REFERENCES os_property_key(id) ON DELETE CASCADE,
    CONSTRAINT fk_prop_key_name_translation FOREIGN KEY (translation_id) REFERENCES translation(id) ON DELETE CASCADE
);

--rollback DROP TABLE os_prop_key_name_tln;



--rollback DROP TABLE os_prop_key_desc_tln;

--changeset sportstech:1.13.6
--comment: Create translation tables for property value names
CREATE TABLE os_prop_val_name_tln (
    property_value_id BIGINT NOT NULL,
    translation_id BIGINT NOT NULL UNIQUE,
    PRIMARY KEY (property_value_id, translation_id),
    CONSTRAINT fk_prop_val_name_property FOREIGN KEY (property_value_id) REFERENCES os_property_value(id) ON DELETE CASCADE,
    CONSTRAINT fk_prop_val_name_translation FOREIGN KEY (translation_id) REFERENCES translation(id) ON DELETE CASCADE
);

--rollback DROP TABLE os_prop_val_name_tln;


--rollback DROP TABLE os_prop_val_desc_tln;

--liquibase formatted sql

--changeset sportstech:1.23.1
--comment: Add last_modified_date column to os_property_key table to match AuditEntity expectations
ALTER TABLE os_property_key ADD COLUMN last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

--rollback ALTER TABLE os_property_key DROP COLUMN last_modified_date;

--changeset sportstech:1.23.2
--comment: Add last_modified_date column to os_property_value table to match AuditEntity expectations
ALTER TABLE os_property_value ADD COLUMN last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

--rollback ALTER TABLE os_property_value DROP COLUMN last_modified_date;

--changeset sportstech:1.23.3
--comment: Add last_modified_date column to os_sku_property table to match AuditEntity expectations
ALTER TABLE os_sku_property ADD COLUMN last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

--rollback ALTER TABLE os_sku_property DROP COLUMN last_modified_date;

--changeset sportstech:1.23.4
--comment: Add version column to os_property_key table for JPA optimistic locking
ALTER TABLE os_property_key ADD COLUMN version BIGINT DEFAULT 0 NOT NULL;

--rollback ALTER TABLE os_property_key DROP COLUMN version;

--changeset sportstech:1.23.5
--comment: Add version column to os_property_value table for JPA optimistic locking
ALTER TABLE os_property_value ADD COLUMN version BIGINT DEFAULT 0 NOT NULL;

--rollback ALTER TABLE os_property_value DROP COLUMN version;

--changeset sportstech:1.23.6
--comment: Add version column to os_sku_property table for JPA optimistic locking
ALTER TABLE os_sku_property ADD COLUMN version BIGINT DEFAULT 0 NOT NULL;

--rollback ALTER TABLE os_sku_property DROP COLUMN version;
