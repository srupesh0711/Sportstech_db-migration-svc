DO $$
DECLARE 
    en_translation_id translation.id%TYPE; 
    de_translation_id translation.id%TYPE;
    en_desc_translation_id translation.id%TYPE; 
    de_desc_translation_id translation.id%TYPE;
    workout_activity_type_id workout_activity_type.id%TYPE;
BEGIN
-- VIBRATION
INSERT INTO translation(language, text) 
VALUES ('en', 'Vibration') 
RETURNING id INTO en_translation_id;

INSERT INTO translation(language, text) 
VALUES ('de', 'Vibration') 
RETURNING id INTO de_translation_id;

INSERT INTO translation(language, text) 
VALUES ('en', 'Vibration') 
RETURNING id INTO en_desc_translation_id;

INSERT INTO translation(language, text) 
VALUES ('de', 'Vibration') 
RETURNING id INTO de_desc_translation_id;

INSERT INTO workout_activity_type (value, index) 
VALUES ('VIBRATION', 11) 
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

