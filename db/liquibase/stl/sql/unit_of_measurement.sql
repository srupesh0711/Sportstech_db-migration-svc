DO $$
DECLARE
    en_translation_id translation.id%TYPE;
    de_translation_id translation.id%TYPE;
    unit_of_measurement_id unit_of_measurement.id%TYPE;
BEGIN
    
    INSERT INTO translation (language, text)
    VALUES ('en', 'min')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'min')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('MINUTES', 7)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);


    INSERT INTO translation (language, text)
    VALUES ('en', 'bpm')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'bpm')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('BPM', 8)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);


    INSERT INTO translation (language, text)
    VALUES ('en', 'kg')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'kg')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('KG', 9)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);

    
    INSERT INTO translation (language, text)
    VALUES ('en', 'km')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'km')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('KM', 10)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);

    INSERT INTO translation (language, text)
    VALUES ('en', 'steps')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'schritte')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('STEPS', 11)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);

    INSERT INTO translation (language, text)
    VALUES ('en', 'kcal')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'kcal')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('KCAL', 12)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);

    INSERT INTO translation (language, text)
    VALUES ('en', 'Hrs')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Std.')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('HRS', 13)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);

    INSERT INTO translation (language, text)
    VALUES ('en', 'Lbs')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Lbs')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('LBS', 14)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);

    INSERT INTO translation (language, text)
    VALUES ('en', 'cm')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'cm')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('CM', 15)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);

    INSERT INTO translation (language, text)
    VALUES ('en', 'Ft.Inch')
    RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Ft.Inch')
    RETURNING id INTO de_translation_id;

    INSERT INTO unit_of_measurement (value, "index")
    VALUES ('FEETINCH', 16)
    RETURNING id INTO unit_of_measurement_id;

    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, en_translation_id);
    INSERT INTO unit_of_measurement_display_name_translation (unit_of_measurement_id, translation_id)
    VALUES (unit_of_measurement_id, de_translation_id);




END $$;

