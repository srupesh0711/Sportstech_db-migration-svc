
-- Sequences
CREATE SEQUENCE IF NOT EXISTS unzer_payment_sessions_id_seq;

-- Table Definition
CREATE TABLE "public"."unzer_payment_sessions" (
    "id" int8 NOT NULL DEFAULT nextval('unzer_payment_sessions_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "payment_type" varchar NOT NULL,
    "paypage_id" varchar NOT NULL,
    "payment_id" varchar,
    "redirect_url" text,
    "embed_token" text,
    "embed_url" text,
    "amount" numeric NOT NULL,
    "currency" varchar NOT NULL,
    "status" varchar NOT NULL DEFAULT 'CREATED'::character varying,
    "expires_at" timestamp,
    "customer_preference" varchar,
    "return_url" text,
    "cancel_url" text,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar,
    "last_modified_by" varchar,
    "version" int8 NOT NULL DEFAULT 0,
    PRIMARY KEY ("id")
);


-- Sequences
CREATE SEQUENCE IF NOT EXISTS unzer_webhooks_id_seq;

-- Table Definition
CREATE TABLE "public"."unzer_webhooks" (
    "id" int8 NOT NULL DEFAULT nextval('unzer_webhooks_id_seq'::regclass),
    "event_type" varchar NOT NULL,
    "payment_id" varchar,
    "paypage_id" varchar,
    "public_key" varchar,
    "retrieve_url" text,
    "webhook_payload" text,
    "processed" bool DEFAULT false,
    "processing_status" varchar DEFAULT 'PENDING'::character varying,
    "processing_error" text,
    "processed_at" timestamp,
    "created_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "last_modified_date" timestamp DEFAULT CURRENT_TIMESTAMP,
    "created_by" varchar DEFAULT 'SYSTEM'::character varying,
    "last_modified_by" varchar DEFAULT 'SYSTEM'::character varying,
    "version" int8 NOT NULL DEFAULT 0,
    PRIMARY KEY ("id")
);
