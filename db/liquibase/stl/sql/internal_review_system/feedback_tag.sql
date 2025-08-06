do $$
	DECLARE translation_id translation.id%TYPE;
	DECLARE translation_id_2 translation.id%TYPE;
	DECLARE app_feedback_tag_enum_id app_feedback_tag_enum.id%TYPE;
begin
	-- inserting 
	INSERT INTO translation (language, text)
	VALUES
	('en','Workout Content')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout-Inhalte')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO app_feedback_tag_enum (value)
	VALUES ('WORKOUT_CONTENT')
	RETURNING id INTO app_feedback_tag_enum_id;
 
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id);
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id_2);

    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','App Performance')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','App-Leistung')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO app_feedback_tag_enum (value)
	VALUES ('APP_PERFORMANCE')
	RETURNING id INTO app_feedback_tag_enum_id;
 
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id);
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id_2);


    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Hardware Issues')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hardware-Problem')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO app_feedback_tag_enum (value)
	VALUES ('HARDWARE_ISSUES')
	RETURNING id INTO app_feedback_tag_enum_id;
 
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id);
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id_2);
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Others')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Andere')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO app_feedback_tag_enum (value)
	VALUES ('OTHERS')
	RETURNING id INTO app_feedback_tag_enum_id;
 
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id);
	INSERT INTO app_feedback_tag_enum_display_name_translation (app_feedback_tag_enum_id, translation_id)
	VALUES (app_feedback_tag_enum_id,translation_id_2);

end $$