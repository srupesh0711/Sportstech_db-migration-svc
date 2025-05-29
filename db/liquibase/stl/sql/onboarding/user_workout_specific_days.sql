DO $$
DECLARE 
    en_translation_id translation.id%TYPE;
    de_translation_id translation.id%TYPE;
    en_desc_translation_id translation.id%TYPE;
    de_desc_translation_id translation.id%TYPE;
    user_workout_specific_days_enum_id user_workout_specific_days_enum.id%TYPE;
BEGIN
    -- MONDAY
    INSERT INTO translation (language, text)
    VALUES ('en', 'Monday') RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Montag') RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Monday.') RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Montag.') RETURNING id INTO de_desc_translation_id;

    INSERT INTO user_workout_specific_days_enum (value, index, active)
    VALUES ('MONDAY', 1, true) RETURNING id INTO user_workout_specific_days_enum_id;

    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_translation_id);
    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_translation_id);

    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_desc_translation_id);
    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_desc_translation_id);

    -- TUESDAY
    INSERT INTO translation (language, text)
    VALUES ('en', 'Tuesday') RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Dienstag') RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Tuesday.') RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Dienstag.') RETURNING id INTO de_desc_translation_id;

    INSERT INTO user_workout_specific_days_enum (value, index, active)
    VALUES ('TUESDAY', 2, true) RETURNING id INTO user_workout_specific_days_enum_id;

    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_translation_id);
    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_translation_id);

    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_desc_translation_id);
    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_desc_translation_id);

    -- WEDNESDAY
    INSERT INTO translation (language, text)
    VALUES ('en', 'Wednesday') RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Mittwoch') RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Wednesday.') RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Mittwoch.') RETURNING id INTO de_desc_translation_id;

    INSERT INTO user_workout_specific_days_enum (value, index, active)
    VALUES ('WEDNESDAY', 3, true) RETURNING id INTO user_workout_specific_days_enum_id;

    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_translation_id);
    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_translation_id);

    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_desc_translation_id);
    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_desc_translation_id);

    -- THURSDAY
    INSERT INTO translation (language, text)
    VALUES ('en', 'Thursday') RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Donnerstag') RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Thursday.') RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Donnerstag.') RETURNING id INTO de_desc_translation_id;

    INSERT INTO user_workout_specific_days_enum (value, index, active)
    VALUES ('THURSDAY', 4, true) RETURNING id INTO user_workout_specific_days_enum_id;

    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_translation_id);
    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_translation_id);

    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_desc_translation_id);
    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_desc_translation_id);

    -- FRIDAY
    INSERT INTO translation (language, text)
    VALUES ('en', 'Friday') RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Freitag') RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', '3-4 Days.') RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Freitag.') RETURNING id INTO de_desc_translation_id;

    INSERT INTO user_workout_specific_days_enum (value, index, active)
    VALUES ('FRIDAY', 5, true) RETURNING id INTO user_workout_specific_days_enum_id;

    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_translation_id);
    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_translation_id);

    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_desc_translation_id);
    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_desc_translation_id);

    -- SATURDAY
    INSERT INTO translation (language, text)
    VALUES ('en', 'Saturday') RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Samstag') RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Saturday.') RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Samstag.') RETURNING id INTO de_desc_translation_id;

    INSERT INTO user_workout_specific_days_enum (value, index, active)
    VALUES ('SATURDAY', 6, true) RETURNING id INTO user_workout_specific_days_enum_id;

    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_translation_id);
    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_translation_id);

    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_desc_translation_id);
    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_desc_translation_id);

    -- SUNDAY
    INSERT INTO translation (language, text)
    VALUES ('en', 'Sunday') RETURNING id INTO en_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Sonntag') RETURNING id INTO de_translation_id;

    INSERT INTO translation (language, text)
    VALUES ('en', 'Sunday') RETURNING id INTO en_desc_translation_id;
    INSERT INTO translation (language, text)
    VALUES ('de', 'Sonntag') RETURNING id INTO de_desc_translation_id;

    INSERT INTO user_workout_specific_days_enum (value, index, active)
    VALUES ('SUNDAY', 7, true) RETURNING id INTO user_workout_specific_days_enum_id;

    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_translation_id);
    INSERT INTO user_workout_specific_days_enum_display_name_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_translation_id);

    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, en_desc_translation_id);
    INSERT INTO user_workout_specific_days_enum_description_translation (user_workout_specific_days_enum_id, translation_id)
    VALUES (user_workout_specific_days_enum_id, de_desc_translation_id);
    
END $$;

