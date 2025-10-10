-- Feed Templates
CREATE TABLE "public"."feed_template" (
    "id" int8 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "name" varchar(255) NOT NULL,
    "description" varchar(500),
    "template_xml" text NOT NULL,
    "is_active" boolean DEFAULT true,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar(100),
    "last_modified_by" varchar(100),
    "version" int8 DEFAULT 0
);

-- Feed Configuration
CREATE TABLE "public"."feed_config" (
    "id" int8 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "channel" varchar(100) NOT NULL,
    "country" varchar(2),
    "locale" varchar(2),
    "template_id" int8 REFERENCES feed_template(id),
    "previous_template_id" int8 REFERENCES feed_template(id),
    "currency" varchar(3) DEFAULT 'EUR',
    "language_code" varchar(5),
    "google_product_category" varchar(50) DEFAULT '995',
    "is_active" boolean DEFAULT true,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar(100),
    "last_modified_by" varchar(100),
    "version" int8 DEFAULT 0,
    UNIQUE(channel, country, locale)
);

-- Feed Generation Log (for monitoring and rollback)
CREATE TABLE "public"."feed_generation_log" (
    "id" int8 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "channel" varchar(100),
    "country" varchar(2),
    "locale" varchar(2),
    "template_id" int8,
    "sku_count" int,
    "error_count" int,
    "warning_count" int,
    "generation_time_ms" int,
    "status" varchar(20) DEFAULT 'SUCCESS',
    "error_details" text,
    "generated_at" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar(100),
    "last_modified_by" varchar(100),
    "version" int8 DEFAULT 0
);

-- Feed Cache (stores pre-generated feed XML)
CREATE TABLE "public"."feed_cache" (
    "id" int8 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "channel" varchar(100) NOT NULL,
    "country" varchar(2),
    "locale" varchar(2),
    "feed_xml" text NOT NULL,
    "template_id" int8 REFERENCES feed_template(id),
    "sku_count" int,
    "file_size_bytes" int,
    "is_active" boolean DEFAULT true,
    "generated_at" timestamp DEFAULT CURRENT_TIMESTAMP,
    "expires_at" timestamp,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar(100),
    "last_modified_by" varchar(100),
    "version" int8 DEFAULT 0,
    UNIQUE(channel, country, locale)
);
