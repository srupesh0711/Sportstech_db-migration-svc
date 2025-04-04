DO $$
DECLARE 
    en_translation_id translation.id%TYPE; 
    de_translation_id translation.id%TYPE;
    en_desc_translation_id translation.id%TYPE; 
    de_desc_translation_id translation.id%TYPE;
    workout_activity_type_id workout_activity_type.id%TYPE;
BEGIN
-- Postnatal
INSERT INTO translation(language, text) 
VALUES ('en', 'Postnatal') 
RETURNING id INTO en_translation_id;

INSERT INTO translation(language, text) 
VALUES ('de', 'Postnatal') 
RETURNING id INTO de_translation_id;

INSERT INTO translation(language, text) 
VALUES ('en', 'Postnatal') 
RETURNING id INTO en_desc_translation_id;

INSERT INTO translation(language, text) 
VALUES ('de', 'Postnatal') 
RETURNING id INTO de_desc_translation_id;

INSERT INTO workout_activity_type (value, index) 
VALUES ('POSTNATAL', 12) 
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
