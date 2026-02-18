
CREATE TABLE IF NOT EXISTS os_category_gallery (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    file_id BIGINT NOT NULL,
    country VARCHAR(10) NOT NULL,
    type VARCHAR(50) DEFAULT 'gallery',
    display_order INTEGER DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_category_gallery_category FOREIGN KEY (category_id) REFERENCES os_category(id) ON DELETE CASCADE,
    CONSTRAINT fk_category_gallery_file FOREIGN KEY (file_id) REFERENCES file(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_category_gallery_category_country ON os_category_gallery(category_id, country);
CREATE INDEX IF NOT EXISTS idx_category_gallery_country ON os_category_gallery(country);

CREATE TABLE IF NOT EXISTS os_sub_category_gallery (
    id BIGSERIAL PRIMARY KEY,
    sub_category_id BIGINT NOT NULL,
    file_id BIGINT NOT NULL,
    country VARCHAR(10) NOT NULL,
    type VARCHAR(50) DEFAULT 'gallery',
    display_order INTEGER DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version INTEGER DEFAULT 0,
    CONSTRAINT fk_sub_category_gallery_sub_category FOREIGN KEY (sub_category_id) REFERENCES os_sub_category(id) ON DELETE CASCADE,
    CONSTRAINT fk_sub_category_gallery_file FOREIGN KEY (file_id) REFERENCES file(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_sub_category_gallery_sub_category_country ON os_sub_category_gallery(sub_category_id, country);
CREATE INDEX IF NOT EXISTS idx_sub_category_gallery_country ON os_sub_category_gallery(country);

CREATE TABLE IF NOT EXISTS os_listing_gallery (
    id BIGSERIAL PRIMARY KEY,
    listing_id BIGINT NOT NULL,
    file_id BIGINT NOT NULL,
    country VARCHAR(10) NOT NULL,
    type VARCHAR(50) DEFAULT 'gallery',
    display_order INTEGER DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version INTEGER DEFAULT 0,
    CONSTRAINT fk_listing_gallery_listing FOREIGN KEY (listing_id) REFERENCES os_listing(id) ON DELETE CASCADE,
    CONSTRAINT fk_listing_gallery_file FOREIGN KEY (file_id) REFERENCES file(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_listing_gallery_listing_country ON os_listing_gallery(listing_id, country);
CREATE INDEX IF NOT EXISTS idx_listing_gallery_country ON os_listing_gallery(country);

CREATE TABLE IF NOT EXISTS os_sku_gallery (
    id BIGSERIAL PRIMARY KEY,
    sku_id BIGINT NOT NULL,
    file_id BIGINT NOT NULL,
    country VARCHAR(10) NOT NULL,
    type VARCHAR(50) DEFAULT 'gallery',
    display_order INTEGER DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version INTEGER DEFAULT 0,
    CONSTRAINT fk_sku_gallery_sku FOREIGN KEY (sku_id) REFERENCES os_sku(id) ON DELETE CASCADE,
    CONSTRAINT fk_sku_gallery_file FOREIGN KEY (file_id) REFERENCES file(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_sku_gallery_sku_country ON os_sku_gallery(sku_id, country);
CREATE INDEX IF NOT EXISTS idx_sku_gallery_country ON os_sku_gallery(country);

