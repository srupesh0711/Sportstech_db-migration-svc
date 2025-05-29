DO $$
DECLARE
    en_translation_id translation.id%TYPE;
    de_translation_id translation.id%TYPE;
    en_desc_translation_id translation.id%TYPE;
    de_desc_translation_id translation.id%TYPE;
    medical_condition_id medical_condition_enum.id%TYPE;
BEGIN
    -- Inserting 'None' condition
    INSERT INTO translation (language, text)
    VALUES ('en', 'None')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Keine')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'None.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Keine.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('NONE', 0)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'Diabetes/ Pre-Diabetes'
    INSERT INTO translation (language, text)
    VALUES ('en', 'Diabetes/ Pre-Diabetes')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Diabetes/ Prädiabetes')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Diabetes/ Pre-Diabetes.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Diabetes/ Prädiabetes.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('DIABETES_PRE_DIABETES', 1)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'High blood pressure'
    INSERT INTO translation (language, text)
    VALUES ('en', 'High blood pressure')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Hoher Blutdruck')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'High blood pressure.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Hoher Blutdruck.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('HIGH_BLOOD_PRESSURE', 2)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'Knee pain'
    INSERT INTO translation (language, text)
    VALUES ('en', 'Knee pain')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Knieprobleme')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Knee pain.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Knieprobleme.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('KNEE_PAIN', 3)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'Back pain'
    INSERT INTO translation (language, text)
    VALUES ('en', 'Back pain')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Rückenbeschwerden')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Back pain.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Rückenbeschwerden.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('BACK_PAIN', 4)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'Shoulder pain'
    INSERT INTO translation (language, text)
    VALUES ('en', 'Shoulder pain')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Schulterprobleme')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Shoulder pain.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Schulterprobleme.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('SHOULDER_PAIN', 5)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'Cardiovascular Conditions'
    INSERT INTO translation (language, text)
    VALUES ('en', 'Cardiovascular Conditions')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Herz-Kreislauf-Erkrankungen')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Cardiovascular Conditions.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Herz-Kreislauf-Erkrankungen.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('CARDIOVASCULAR_CONDITIONS', 6)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'Asthma'
    INSERT INTO translation (language, text)
    VALUES ('en', 'Asthma')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Asthma')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Asthma.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Asthma.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('ASTHMA', 7)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);

    -- Inserting 'Other'
    INSERT INTO translation (language, text)
    VALUES ('en', 'Other')
    RETURNING id INTO en_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Andere')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Other.')
    RETURNING id INTO en_desc_translation_id;
    
    INSERT INTO translation (language, text)
    VALUES ('de', 'Andere.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO medical_condition_enum (value, index)
    VALUES ('OTHER', 8)
    RETURNING id INTO medical_condition_id;

    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_translation_id);
    
    INSERT INTO medical_condition_display_name_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_translation_id);

    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, en_desc_translation_id);
    
    INSERT INTO medical_condition_description_translation (medical_condition_id, translation_id)
    VALUES (medical_condition_id, de_desc_translation_id);
END $$;

