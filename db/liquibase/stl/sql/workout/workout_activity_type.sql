
DO $$
DECLARE 
    en_translation_id translation.id%TYPE; 
    de_translation_id translation.id%TYPE;
    en_desc_translation_id translation.id%TYPE; 
    de_desc_translation_id translation.id%TYPE;
    workout_activity_type_id workout_activity_type.id%TYPE;
BEGIN

     -- Running
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Running')
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Laufen') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Running.') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Laufen.') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('RUNNING', 1) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- Walking
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Walking') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Gehen') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Walking.') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Gehen.') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('WALKING', 2) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- Cycling
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Cycling') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Radfahren') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Cycling') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Radfahren') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('CYCLING', 3) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- Rowing
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Running') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Rudern') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Rowing') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Rudern') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('ROWING', 4) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- Cardio
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Cardio') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Ausdauer') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Cardio.') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Ausdauer') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('CARDIO', 5) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- Strength
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Strength') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Kraft') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Cardio.') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Kraft') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('STRENGTH', 6) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- YOGA
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Yoga') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Yoga') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Yoga.') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Yoga.') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('YOGA',7 ) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- Stretching
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Stretching') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Dehnen') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Stretching') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Dehnen.') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('STRETCHING', 8) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
    
    -- Others
    INSERT INTO translation(language, text) 
    VALUES ('en', 'Others') 
    RETURNING id INTO en_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Andere') 
    RETURNING id INTO de_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('en', 'Others.') 
    RETURNING id INTO en_desc_translation_id;

    INSERT INTO translation(language, text) 
    VALUES ('de', 'Andere.') 
    RETURNING id INTO de_desc_translation_id;

    INSERT INTO workout_activity_type (value, index) 
    VALUES ('OTHERS', 9) 
    RETURNING id INTO workout_activity_type_id;

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_translation_id);

    INSERT INTO workout_activity_type_display_name_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, en_desc_translation_id);

    INSERT INTO workout_activity_type_description_translation (workout_activity_type_id, translation_id) 
    VALUES (workout_activity_type_id, de_desc_translation_id);
END $$;