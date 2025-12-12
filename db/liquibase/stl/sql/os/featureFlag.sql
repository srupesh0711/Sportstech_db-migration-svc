

CREATE TABLE os_feature_flag (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    created_by VARCHAR NULL,
    created_date TIMESTAMP NULL,
    last_modified_by VARCHAR NULL,
    last_modified_date TIMESTAMP NULL,
    version INT4 NULL,
    flag_key VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(255) NULL,
    description TEXT NULL,
    enabled BOOLEAN NOT NULL DEFAULT FALSE,
    environment VARCHAR(100) NULL
);