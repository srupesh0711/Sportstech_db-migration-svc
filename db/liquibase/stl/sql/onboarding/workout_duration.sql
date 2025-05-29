do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE workout_duration_enum_id workout_duration_enum.id%TYPE;
begin
	-- 15 MINUTES
	INSERT INTO translation (language, text)
	VALUES
	('en','10-15 Minutes')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','10-15 Minuten')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','10-15 Minutes.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','10-15 Minuten.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO workout_duration_enum (value, index, active)
	VALUES ('10_15_MINUTES',0, true)
	RETURNING id INTO workout_duration_enum_id;
 
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_translation_id);
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_translation_id);
	
	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_desc_translation_id);
	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_desc_translation_id);

	-- 20-30 Minutes
	INSERT INTO translation (language, text)
	VALUES
	('en','20-30 Minutes')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','20-30 Minuten')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','20-30 Minutes.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','20-30 Minuten.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO workout_duration_enum (value, index, active)
	VALUES ('20_30_MINUTES', 1, true)
	RETURNING id INTO workout_duration_enum_id;
 
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_translation_id);
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_translation_id);

	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_desc_translation_id);
	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_desc_translation_id);

        -- 30-45 Minutes or More
	INSERT INTO translation (language, text)
	VALUES
	('en','30-45 Minutes')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','30-45 Minuten')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','30-45 Minutes.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','30-45 Minuten.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO workout_duration_enum (value, index, active)
	VALUES ('30_45_MINUTES', 2, true)
	RETURNING id INTO workout_duration_enum_id;
 
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_translation_id);
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_translation_id);

	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_desc_translation_id);
	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_desc_translation_id);

end $$
