

-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_address_id_seq;

-- Table Definition
CREATE TABLE "public"."os_address" (
    "id" int8 NOT NULL DEFAULT nextval('os_address_id_seq'::regclass),
    "salutation" varchar,
    "first_name" varchar NOT NULL,
    "last_name" varchar NOT NULL,
    "street" varchar NOT NULL,
    "postal_code" varchar NOT NULL,
    "location" varchar NOT NULL,
    "country" varchar NOT NULL,
    "phone_number" varchar,
    "address_type" varchar NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "plenty_address_id" int8,
    "is_default" bool NOT NULL DEFAULT true,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_bestseller_content" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "category_id" int8,
    "country" varchar,
    "bestseller_content" text,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_cart_id_seq;

-- Table Definition
CREATE TABLE "public"."os_cart" (
    "id" int8 NOT NULL DEFAULT nextval('os_cart_id_seq'::regclass),
    "user_id" int8 NOT NULL,
    "status" varchar NOT NULL DEFAULT 'ACTIVE'::character varying,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "total_shipping_cost" numeric DEFAULT 0.00,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_cart_items_id_seq;

-- Table Definition
CREATE TABLE "public"."os_cart_items" (
    "id" int8 NOT NULL DEFAULT nextval('os_cart_items_id_seq'::regclass),
    "cart_id" int8 NOT NULL,
    "quantity" int4 NOT NULL DEFAULT 1,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "plenty_variation_id" int8,
    "shipping_type" varchar DEFAULT 'STANDARD'::character varying,
    "shipping_cost" numeric DEFAULT 0.00,
    "shipping_option_id" int8,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_cart_items"."shipping_option_id" IS 'Reference to the shipping option selected for this cart item';



-- Table Definition
CREATE TABLE "public"."os_cat_des_tln" (
    "category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_cat_enabled_info" (
    "id" int8 NOT NULL,
    "category_id" int8,
    "country" varchar,
    "enabled" bool,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_cat_faq_a_tln" (
    "faq_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_cat_faq_q_tln" (
    "faq_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_cat_mobile_des_tln" (
    "category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_cat_name_tln" (
    "category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_cat_sub_title_tln" (
    "category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_category" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "bestseller_id" int8,
    "display_order" int4 DEFAULT 0,
    "category_static_page_name" varchar DEFAULT ''::character varying,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_category_faq" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "category_id" int8,
    "position" int4,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_category_image" (
    "id" int8 NOT NULL,
    "type" varchar,
    "category_id" int8,
    "file_id" int8,
    "display_order" int4 DEFAULT 0,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_category_image"."display_order" IS 'Defines the display order of category images, lower numbers appear first';



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_category_page_name_id_seq;

-- Table Definition
CREATE TABLE "public"."os_category_page_name" (
    "id" int8 NOT NULL DEFAULT nextval('os_category_page_name_id_seq'::regclass),
    "category_id" int8,
    "country" varchar NOT NULL,
    "page_name" text NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_listing" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "sub_category_id" int8,
    "display_order" int4 DEFAULT 0,
    "listing_static_page_name" varchar DEFAULT ''::character varying,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_listing_content" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "listing_id" int8,
    "country" varchar,
    "content" text,
    "function" text,
    "software" text,
    "data" text,
    "technical_data" text,
    "description" text,
    "product_safety_info" text,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_listing_enabled_info" (
    "id" int8 NOT NULL,
    "listing_id" int8,
    "country" varchar,
    "enabled" bool,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_listing_faq" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "listing_id" int8,
    "position" int4,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_listing_image" (
    "id" int8 NOT NULL,
    "type" varchar,
    "listing_id" int8,
    "file_id" int8,
    "display_order" int4 DEFAULT 0,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_listing_image"."display_order" IS 'Defines the display order of listing images, lower numbers appear first';



-- Table Definition
CREATE TABLE "public"."os_listing_manual" (
    "id" int8 NOT NULL,
    "country" varchar,
    "listing_id" int8,
    "file_id" int8,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_listing_page_name_id_seq;

-- Table Definition
CREATE TABLE "public"."os_listing_page_name" (
    "id" int8 NOT NULL DEFAULT nextval('os_listing_page_name_id_seq'::regclass),
    "listing_id" int8,
    "country" varchar NOT NULL,
    "page_name" text NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_listing_tag_id_seq;

-- Table Definition
CREATE TABLE "public"."os_listing_tag" (
    "id" int8 NOT NULL DEFAULT nextval('os_listing_tag_id_seq'::regclass),
    "listing_id" int8,
    "tag_name" varchar NOT NULL,
    "tag_value" varchar,
    "country" varchar NOT NULL,
    "is_enabled" bool DEFAULT true,
    "display_order" int4,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar,
    "last_modified_by" varchar,
    "version" int8 DEFAULT 0,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_lst_des_tln" (
    "listing_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_lst_faq_a_tln" (
    "faq_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_lst_faq_q_tln" (
    "faq_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_lst_name_tln" (
    "listing_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_order" (
    "id" int8 NOT NULL,
    "user_id" int8,
    "cart_id" int8,
    "order_number" varchar NOT NULL,
    "status" varchar NOT NULL,
    "plenty_order_id" int8,
    "country" varchar NOT NULL,
    "currency" varchar NOT NULL,
    "currency_symbol" varchar,
    "subtotal" numeric NOT NULL,
    "tax_amount" numeric NOT NULL,
    "shipping_amount" numeric,
    "total_amount" numeric NOT NULL,
    "billing_address_id" int8,
    "shipping_address_id" int8,
    "payment_method" varchar,
    "payment_status" varchar,
    "payment_transaction_id" varchar,
    "payment_date" timestamp,
    "shipping_method" varchar,
    "tracking_number" varchar,
    "shipped_date" timestamp,
    "delivered_date" timestamp,
    "order_notes" text,
    "created_by" varchar,
    "created_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_by" varchar,
    "version" int4 DEFAULT 0,
    "total_shipping_cost" numeric DEFAULT 0.00,
    "unzer_paypage_id" varchar,
    "payment_gateway" varchar DEFAULT 'UNZER'::character varying,
    "guest_email" varchar,
    "guest_first_name" varchar,
    "guest_last_name" varchar,
    "guest_phone_number" varchar,
    "shipping_cost" numeric,
    "plenty_contact_id" int8,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_order"."guest_email" IS 'Email address for guest orders (when user_id is null)';
COMMENT ON COLUMN "public"."os_order"."guest_first_name" IS 'First name for guest orders (when user_id is null)';
COMMENT ON COLUMN "public"."os_order"."guest_last_name" IS 'Last name for guest orders (when user_id is null)';
COMMENT ON COLUMN "public"."os_order"."guest_phone_number" IS 'Phone number for guest orders (when user_id is null)';



-- Table Definition
CREATE TABLE "public"."os_order_item" (
    "id" int8 NOT NULL,
    "order_id" int8 NOT NULL,
    "plenty_variation_id" int8 NOT NULL,
    "sku_name" varchar NOT NULL,
    "variation_type" varchar,
    "variation_name" varchar,
    "color" varchar,
    "color_code" varchar,
    "image_file_id" int8,
    "quantity" int4 NOT NULL,
    "display_price" numeric,
    "unit_price" numeric NOT NULL,
    "savings_type" varchar,
    "savings" numeric,
    "currency" varchar NOT NULL,
    "currency_symbol" varchar,
    "total_price" numeric NOT NULL,
    "tax_rate" numeric,
    "tax_amount" numeric,
    "created_by" varchar,
    "created_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_by" varchar,
    "version" int4 DEFAULT 0,
    "shipping_cost" numeric,
    "shipping_type" varchar,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_order_payment_tracking" (
    "id" int8 NOT NULL,
    "order_id" int8 NOT NULL,
    "payment_provider" varchar NOT NULL,
    "transaction_id" varchar,
    "payment_id" varchar,
    "payer_id" varchar,
    "payment_status" varchar,
    "payment_amount" numeric,
    "payment_currency" varchar,
    "payment_date" timestamp,
    "webhook_event_type" varchar,
    "webhook_payload" text,
    "webhook_signature" varchar,
    "processing_status" varchar,
    "processing_error" text,
    "created_by" varchar,
    "created_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_by" varchar,
    "version" int4 DEFAULT 0,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_order_plenty_market_mapping" (
    "id" int8 NOT NULL,
    "order_id" int8 NOT NULL,
    "plenty_order_id" int8,
    "plenty_status_id" int4,
    "sync_status" varchar,
    "sync_attempts" int4 DEFAULT 0,
    "last_sync_attempt" timestamp,
    "sync_error_message" text,
    "plenty_response" text,
    "created_by" varchar,
    "created_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_modified_by" varchar,
    "version" int4 DEFAULT 0,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_property_type_id_seq1;

-- Table Definition
CREATE TABLE "public"."os_property_type" (
    "id" int8 NOT NULL DEFAULT nextval('os_property_type_id_seq1'::regclass),
    "property_key" varchar NOT NULL,
    "data_type" varchar NOT NULL,
    "unit_symbol" varchar,
    "is_enabled" bool NOT NULL DEFAULT true,
    "display_order" int4 DEFAULT 0,
    "min_value" numeric,
    "max_value" numeric,
    "step_size" numeric,
    "created_date" timestamp DEFAULT now(),
    "last_modified_date" timestamp DEFAULT now(),
    "created_by" varchar DEFAULT 'system'::character varying,
    "last_modified_by" varchar DEFAULT 'system'::character varying,
    "version" int8 NOT NULL DEFAULT 0,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_property_type_desc_tln_id_seq1;

-- Table Definition
CREATE TABLE "public"."os_property_type_desc_tln" (
    "id" int8 NOT NULL DEFAULT nextval('os_property_type_desc_tln_id_seq1'::regclass),
    "property_type_id" int8 NOT NULL,
    "translation_id" int8 NOT NULL,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_property_type_name_tln_id_seq1;

-- Table Definition
CREATE TABLE "public"."os_property_type_name_tln" (
    "id" int8 NOT NULL DEFAULT nextval('os_property_type_name_tln_id_seq1'::regclass),
    "property_type_id" int8 NOT NULL,
    "translation_id" int8 NOT NULL,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_shipping_option_tag_id_seq;

-- Table Definition
CREATE TABLE "public"."os_shipping_option_tag" (
    "id" int8 NOT NULL DEFAULT nextval('os_shipping_option_tag_id_seq'::regclass),
    "shipping_option_id" int8,
    "tag_name" varchar NOT NULL,
    "tag_value" varchar,
    "country" varchar NOT NULL,
    "is_enabled" bool DEFAULT true,
    "display_order" int4,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar,
    "last_modified_by" varchar,
    "version" int8 DEFAULT 0,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_sku" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "listing_id" int8,
    "color" varchar,
    "color_code" varchar,
    "stock" int8,
    "variation_type_id" int8,
    "is_default" bool DEFAULT false,
    "texture_url" varchar,
    "plenty_variation_id" int8,
    "page_name" varchar,
    "plenty_variation_number" varchar,
    "sku_static_page_name" varchar DEFAULT ''::character varying,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_sku"."variation_type_id" IS 'Foreign key reference to os_sku_variation_type_enum table';



-- Table Definition
CREATE TABLE "public"."os_sku_enabled_info" (
    "id" int8 NOT NULL,
    "sku_id" int8,
    "country" varchar,
    "enabled" bool,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_sku_image" (
    "id" int8 NOT NULL,
    "type" varchar,
    "sku_id" int8,
    "file_id" int8,
    "display_order" int4 DEFAULT 0,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_sku_image"."display_order" IS 'Defines the display order of SKU images, lower numbers appear first';



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_sku_page_name_id_seq;

-- Table Definition
CREATE TABLE "public"."os_sku_page_name" (
    "id" int8 NOT NULL DEFAULT nextval('os_sku_page_name_id_seq'::regclass),
    "sku_id" int8,
    "country" varchar NOT NULL,
    "page_name" text NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_sku_price" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "sku_id" int8,
    "country" varchar,
    "display_price" numeric,
    "final_price" numeric,
    "savings_type" varchar,
    "savings" numeric,
    "currency" varchar,
    "currency_symbol" varchar,
    "currency_display" varchar,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_sku_property_id_seq1;

-- Table Definition
CREATE TABLE "public"."os_sku_property" (
    "id" int8 NOT NULL DEFAULT nextval('os_sku_property_id_seq1'::regclass),
    "sku_id" int8,
    "property_type_id" int8 NOT NULL,
    "country" varchar NOT NULL,
    "numeric_value" numeric,
    "text_value" varchar,
    "boolean_value" bool,
    "is_enabled" bool NOT NULL DEFAULT true,
    "display_order" int4 DEFAULT 0,
    "created_date" timestamp DEFAULT now(),
    "last_modified_date" timestamp DEFAULT now(),
    "created_by" varchar DEFAULT 'system'::character varying,
    "last_modified_by" varchar DEFAULT 'system'::character varying,
    "version" int8 NOT NULL DEFAULT 0,
    PRIMARY KEY ("id")
);


-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_sku_property_value_tln_id_seq1;

-- Table Definition
CREATE TABLE "public"."os_sku_property_value_tln" (
    "id" int8 NOT NULL DEFAULT nextval('os_sku_property_value_tln_id_seq1'::regclass),
    "sku_property_id" int8 NOT NULL,
    "translation_id" int8 NOT NULL,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_sku_recommendation" (
    "source_sku_id" int8 NOT NULL,
    "recommended_sku_id" int8 NOT NULL,
    PRIMARY KEY ("source_sku_id","recommended_sku_id")
);



-- Table Definition
CREATE TABLE "public"."os_sku_shipping_option" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "sku_id" int8,
    "country" varchar,
    "min_delivery_days" int4,
    "max_delivery_days" int4,
    "shipping_type" varchar NOT NULL DEFAULT 'STANDARD'::character varying,
    "shipping_cost" numeric NOT NULL DEFAULT 0.00,
    "is_enabled" bool NOT NULL DEFAULT true,
    "is_visible" bool NOT NULL DEFAULT true,
    "is_default" bool NOT NULL DEFAULT false,
    "name" varchar NOT NULL DEFAULT ''::character varying,
    "description" varchar NOT NULL DEFAULT ''::character varying,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_sku_tag_id_seq;

-- Table Definition
CREATE TABLE "public"."os_sku_tag" (
    "id" int8 NOT NULL DEFAULT nextval('os_sku_tag_id_seq'::regclass),
    "sku_id" int8,
    "tag_name" varchar NOT NULL,
    "tag_value" varchar,
    "country" varchar NOT NULL,
    "is_enabled" bool DEFAULT true,
    "display_order" int4,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar,
    "last_modified_by" varchar,
    "version" int8 DEFAULT 0,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_sku_var_desc_tln" (
    "sku_id" int8 NOT NULL,
    "translation_id" int8 NOT NULL,
    PRIMARY KEY ("sku_id","translation_id")
);



-- Table Definition
CREATE TABLE "public"."os_sku_var_name_tln" (
    "sku_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_sku_var_ty_des_tln" (
    "enum_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_sku_var_ty_name_tln" (
    "enum_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_sku_variation_type_enum" (
    "id" int8 NOT NULL,
    "value" varchar,
    "index" int4,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_sub_cat_des_tln" (
    "sub_category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_sub_cat_enabled_info" (
    "id" int8 NOT NULL,
    "sub_category_id" int8,
    "country" varchar,
    "enabled" bool,
    PRIMARY KEY ("id")
);



-- Table Definition
CREATE TABLE "public"."os_sub_cat_mobile_des_tln" (
    "sub_category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_sub_cat_name_tln" (
    "sub_category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_sub_cat_sub_title_tln" (
    "sub_category_id" int8,
    "translation_id" int8
);



-- Table Definition
CREATE TABLE "public"."os_sub_category" (
    "id" int8 NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "category_id" int8,
    "display_order" int4 DEFAULT 0,
    "sub_category_static_page_name" varchar DEFAULT ''::character varying,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_sub_category_hero_image_id_seq;

-- Table Definition
CREATE TABLE "public"."os_sub_category_hero_image" (
    "id" int8 NOT NULL DEFAULT nextval('os_sub_category_hero_image_id_seq'::regclass),
    "type" varchar,
    "sub_category_id" int8,
    "file_id" int8,
    "display_order" int4 DEFAULT 0,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_sub_category_hero_image"."display_order" IS 'Defines the display order of subcategory hero images, lower numbers appear first';



-- Table Definition
CREATE TABLE "public"."os_sub_category_image" (
    "id" int8 NOT NULL,
    "type" varchar,
    "sub_category_id" int8,
    "file_id" int8,
    "display_order" int4 DEFAULT 0,
    PRIMARY KEY ("id")
);

-- Column Comments
COMMENT ON COLUMN "public"."os_sub_category_image"."display_order" IS 'Defines the display order of subcategory images, lower numbers appear first';



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_sub_category_page_name_id_seq;

-- Table Definition
CREATE TABLE "public"."os_sub_category_page_name" (
    "id" int8 NOT NULL DEFAULT nextval('os_sub_category_page_name_id_seq'::regclass),
    "sub_category_id" int8,
    "country" varchar NOT NULL,
    "page_name" text NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_user_id_seq;

-- Table Definition
CREATE TABLE "public"."os_user" (
    "id" int8 NOT NULL DEFAULT nextval('os_user_id_seq'::regclass),
    "sportstech_registration_id" int8,
    "salutation" varchar,
    "first_name" varchar NOT NULL,
    "last_name" varchar NOT NULL,
    "email" varchar NOT NULL,
    "password" varchar NOT NULL,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    "plenty_contact_id" int8,
    "unzer_customer_id" varchar,
    PRIMARY KEY ("id")
);



-- Sequences
CREATE SEQUENCE IF NOT EXISTS os_user_address_id_seq;

-- Table Definition
CREATE TABLE "public"."os_user_address" (
    "id" int8 NOT NULL DEFAULT nextval('os_user_address_id_seq'::regclass),
    "user_id" int8 NOT NULL,
    "address_id" int8 NOT NULL,
    "is_default" bool DEFAULT false,
    "created_by" varchar,
    "created_date" timestamp,
    "last_modified_by" varchar,
    "last_modified_date" timestamp,
    "version" int4,
    PRIMARY KEY ("id")
);

