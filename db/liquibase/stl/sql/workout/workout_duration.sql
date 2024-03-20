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
	('en','15 Minutes')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','15 Minuten')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','15 Minutes.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','15 Minuten.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO workout_duration_enum (value, index)
	VALUES ('15_MINUTES',0)
	RETURNING id INTO workout_duration_enum_id;
 
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_translation_id);
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_translation_id);
	
	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_desc_translation_id);
	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_desc_translation_id);

	-- 30 Minutes
	INSERT INTO translation (language, text)
	VALUES
	('en','30 Minutes')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','30 Minuten')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','30 Minutes.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','30 Minuten.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO workout_duration_enum (value, index)
	VALUES ('30_MINUTES', 1)
	RETURNING id INTO workout_duration_enum_id;
 
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_translation_id);
	INSERT INTO workout_duration_enum_display_name_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_translation_id);

	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, en_desc_translation_id);
	INSERT INTO workout_duration_enum_description_translation (workout_duration_enum_id, translation_id)
	VALUES (workout_duration_enum_id, de_desc_translation_id);

	-- 45 Minutes or More
	INSERT INTO translation (language, text)
	VALUES
	('en','45 Minutes or more')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','45 Minuten oder mehr')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','45 Minutes or more.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','45 Minuten oder mehr.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO workout_duration_enum (value, index)
	VALUES ('45_MINUTES_OR_MORE', 2)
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