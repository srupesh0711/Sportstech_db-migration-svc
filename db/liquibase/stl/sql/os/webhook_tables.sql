-- Webhook Event Table
CREATE TABLE "public"."os_webhook_event" (
    "id" BIGSERIAL PRIMARY KEY,
    "webhook_id" VARCHAR(255) NOT NULL UNIQUE,
    "event_type" VARCHAR(100) NOT NULL,
    "order_id" BIGINT NOT NULL,
    "plenty_order_id" BIGINT,
    "payload" JSONB,
    "processed_at" TIMESTAMP,
    "processing_status" VARCHAR(50) DEFAULT 'PENDING',
    "error_message" TEXT,
    "retry_count" INTEGER DEFAULT 0,
    "created_by" VARCHAR,
    "created_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_modified_by" VARCHAR,
    "last_modified_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "version" INTEGER DEFAULT 0,
    
    CONSTRAINT "fk_webhook_event_order" FOREIGN KEY ("order_id") REFERENCES "os_order"("id")
);

-- Order Journey Tracking Table
CREATE TABLE "public"."os_order_journey" (
    "id" BIGSERIAL PRIMARY KEY,
    "order_id" BIGINT NOT NULL,
    "previous_status" VARCHAR(50),
    "new_status" VARCHAR(50) NOT NULL,
    "plenty_status_id" INTEGER,
    "plenty_status_name" VARCHAR(255),
    "status_source" VARCHAR(100) NOT NULL,
    "webhook_event_id" BIGINT,
    "notes" TEXT,
    "changed_by" VARCHAR(255),
    "created_by" VARCHAR,
    "created_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_modified_by" VARCHAR,
    "last_modified_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "version" INTEGER DEFAULT 0,
    
    CONSTRAINT "fk_order_journey_order" FOREIGN KEY ("order_id") REFERENCES "os_order"("id"),
    CONSTRAINT "fk_order_journey_webhook" FOREIGN KEY ("webhook_event_id") REFERENCES "os_webhook_event"("id")
);

-- Indexes for performance
CREATE INDEX "idx_webhook_event_webhook_id" ON "os_webhook_event"("webhook_id");
CREATE INDEX "idx_webhook_event_order_id" ON "os_webhook_event"("order_id");
CREATE INDEX "idx_webhook_event_type" ON "os_webhook_event"("event_type");
CREATE INDEX "idx_webhook_event_status" ON "os_webhook_event"("processing_status");
CREATE INDEX "idx_webhook_event_plenty_order" ON "os_webhook_event"("plenty_order_id");

CREATE INDEX "idx_order_journey_order_id" ON "os_order_journey"("order_id");
CREATE INDEX "idx_order_journey_status" ON "os_order_journey"("new_status");
CREATE INDEX "idx_order_journey_source" ON "os_order_journey"("status_source");
CREATE INDEX "idx_order_journey_plenty_status" ON "os_order_journey"("plenty_status_id");
CREATE INDEX "idx_order_journey_created_date" ON "os_order_journey"("created_date");
