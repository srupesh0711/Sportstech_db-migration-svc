DO $$
DECLARE
    en_translation_id translation.id%TYPE;
    de_translation_id translation.id%TYPE;
    en_desc_translation_id translation.id%TYPE;
    de_desc_translation_id translation.id%TYPE;
    bmi_classification_id bmi_classification.id%TYPE;
BEGIN
    -- Underweight
    INSERT INTO translation (language, text)
    VALUES ('en', 'Underweight')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Untergewichtig')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Underweight.')
    RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Untergewichtig.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO bmi_classification (value, "index", min, max)
    VALUES ('UNDERWEIGHT', 1, 0, 18.5)
    RETURNING id INTO bmi_classification_id;

    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_translation_id);
    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_translation_id);

    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_desc_translation_id);
    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_desc_translation_id);

    -- Normalweight
    INSERT INTO translation (language, text)
    VALUES ('en', 'Normal')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Normal')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Normal.')
    RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Normal.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO bmi_classification (value, "index", min, max)
    VALUES ('NORMAL', 2, 18.5, 24.9)
    RETURNING id INTO bmi_classification_id;

    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_translation_id);
    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_translation_id);

    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_desc_translation_id);
    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_desc_translation_id);

    -- Overweight
    INSERT INTO translation (language, text)
    VALUES ('en', 'Overweight')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Übergewichtig')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Overweight.')
    RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Übergewichtig.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO bmi_classification (value, "index", min, max)
    VALUES ('OVERWEIGHT', 3, 25, 29.9)
    RETURNING id INTO bmi_classification_id;

    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_translation_id);
    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_translation_id);

    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_desc_translation_id);
    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_desc_translation_id);

    -- Obese
    INSERT INTO translation (language, text)
    VALUES ('en', 'Obese')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Obese')
    RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Obese.')
    RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Obese.')
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO bmi_classification (value, "index", min, max)
    VALUES ('OBESE', 4, 30, NULL)
    RETURNING id INTO bmi_classification_id;

    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_translation_id);
    INSERT INTO bmi_classification_display_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_translation_id);

    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, en_desc_translation_id);
    INSERT INTO bmi_classification_description_name_translation (bmi_classification_id, translation_id)
    VALUES (bmi_classification_id, de_desc_translation_id);

END $$;

