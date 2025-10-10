-- ============================================
-- Ensure sequence exists for os_sku_variation_type_enum.id
-- ============================================

DO $$
BEGIN
    -- Only create the sequence if it does not exist
    IF NOT EXISTS (
        SELECT 1 FROM pg_class c
        JOIN pg_namespace n ON n.oid = c.relnamespace
        WHERE c.relname = 'os_sku_variation_type_enum_id_seq'
        AND n.nspname = 'public'
    ) THEN
        CREATE SEQUENCE os_sku_variation_type_enum_id_seq;
    END IF;
END $$;

-- ============================================
-- Set default value for os_sku_variation_type_enum.id using the sequence
-- ============================================

ALTER TABLE os_sku_variation_type_enum
ALTER COLUMN id SET DEFAULT nextval('os_sku_variation_type_enum_id_seq');

-- ============================================
-- Insert translations and variation types
-- ============================================

DO $$
DECLARE
    new_en_translation_id bigint;
    new_de_translation_id bigint;
    demo_en_translation_id bigint;
    demo_de_translation_id bigint;
    new_enum_id bigint;
    demo_enum_id bigint;
BEGIN
    -- Insert English translation for "New"
    INSERT INTO "translation" ("language", "text", "country")
    VALUES ('en', 'New', 'ALL')
    RETURNING id INTO new_en_translation_id;
    
    -- Insert German translation for "New"
    INSERT INTO "translation" ("language", "text", "country")
    VALUES ('de', 'Neu', 'ALL')
    RETURNING id INTO new_de_translation_id;
    
    -- Insert English translation for "Demonstration Device"
    INSERT INTO "translation" ("language", "text", "country")
    VALUES ('en', 'Demonstration Device', 'ALL')
    RETURNING id INTO demo_en_translation_id;
    
    -- Insert German translation for "Demonstration Device"
    INSERT INTO "translation" ("language", "text", "country")
    VALUES ('de', 'Vorführgerät', 'ALL')
    RETURNING id INTO demo_de_translation_id;
    
    -- Insert NEW variation type
    INSERT INTO "os_sku_variation_type_enum" ("value", "index")
    VALUES ('NEW', 1)
    RETURNING id INTO new_enum_id;
    
    -- Insert DEMO variation type
    INSERT INTO "os_sku_variation_type_enum" ("value", "index")
    VALUES ('DEMO', 2)
    RETURNING id INTO demo_enum_id;
    
    -- Link NEW enum with English translation
    INSERT INTO "os_sku_var_ty_name_tln" ("enum_id", "translation_id")
    VALUES (new_enum_id, new_en_translation_id);
    
    -- Link NEW enum with German translation
    INSERT INTO "os_sku_var_ty_name_tln" ("enum_id", "translation_id")
    VALUES (new_enum_id, new_de_translation_id);
    
    -- Link DEMO enum with English translation
    INSERT INTO "os_sku_var_ty_name_tln" ("enum_id", "translation_id")
    VALUES (demo_enum_id, demo_en_translation_id);
    
    -- Link DEMO enum with German translation
    INSERT INTO "os_sku_var_ty_name_tln" ("enum_id", "translation_id")
    VALUES (demo_enum_id, demo_de_translation_id);
END $$;
