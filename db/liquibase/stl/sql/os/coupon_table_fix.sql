ALTER TABLE os_cb_rule
ADD COLUMN created_by VARCHAR(128);

ALTER TABLE os_cb_rule
ADD COLUMN created_date TIMESTAMP;

ALTER TABLE os_cb_rule
ADD COLUMN last_modified_by VARCHAR(128);

ALTER TABLE os_cb_rule
ADD COLUMN last_modified_date TIMESTAMP;

ALTER TABLE os_cb_rule
ADD COLUMN version INTEGER DEFAULT 0;