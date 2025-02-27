DO $$
DECLARE 
    translation_id translation.id%TYPE;
    free_extension_reason_category_id free_extension_reason_category.id%TYPE;
    translation_id_2 translation.id%TYPE;
    desc_translation_id translation.id%TYPE;
    desc_translation_id_2 translation.id%TYPE;
BEGIN
    -- Insert 'OTHER' translations (display name)
    INSERT INTO translation (language, text)
    VALUES ('en', 'Other')
    RETURNING id INTO translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Andere')
    RETURNING id INTO translation_id_2;

    -- Insert 'OTHER' description translations
    INSERT INTO translation (language, text)
    VALUES ('en', 'Used when no specific category applies')
    RETURNING id INTO desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Wird verwendet, wenn keine spezifische Kategorie zutrifft')
    RETURNING id INTO desc_translation_id_2;

    -- Insert 'OTHER' into free_extension_reason_category
    INSERT INTO free_extension_reason_category (value, "index")
    VALUES ('OTHER', 0)
    RETURNING id INTO free_extension_reason_category_id;

    -- Map display name translations
    INSERT INTO free_extension_reason_category_display_name_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, translation_id);

    INSERT INTO free_extension_reason_category_display_name_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, translation_id_2);
    
    -- Map description translations
    INSERT INTO free_extension_reason_category_description_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, desc_translation_id);

    INSERT INTO free_extension_reason_category_description_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, desc_translation_id_2);
  
    -- Insert 'ON_CANCELLATION' translations (display name)
    INSERT INTO translation (language, text)
    VALUES ('en', 'On Cancellation')
    RETURNING id INTO translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Bei Stornierung') -- Proper translation
    RETURNING id INTO translation_id_2;

    -- Insert 'ON_CANCELLATION' description translations
    INSERT INTO translation (language, text)
    VALUES ('en', 'Used when a subscription is extended due to cancellation')
    RETURNING id INTO desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Wird verwendet, wenn ein Abonnement aufgrund einer Stornierung verlängert wird')
    RETURNING id INTO desc_translation_id_2;

    -- Insert 'ON_CANCELLATION' into free_extension_reason_category
    INSERT INTO free_extension_reason_category (value, "index")
    VALUES ('ON_CANCELLATION', 1)
    RETURNING id INTO free_extension_reason_category_id;

    -- Map display name translations
    INSERT INTO free_extension_reason_category_display_name_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, translation_id);

    INSERT INTO free_extension_reason_category_display_name_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, translation_id_2);

    -- Map description translations
    INSERT INTO free_extension_reason_category_description_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, desc_translation_id);

    INSERT INTO free_extension_reason_category_description_translation (free_extension_reason_category_id, translation_id)
    VALUES (free_extension_reason_category_id, desc_translation_id_2);
END $$;
