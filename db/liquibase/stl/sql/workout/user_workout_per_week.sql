do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE user_workout_per_week_enum_id user_workout_per_week_enum.id%TYPE;
begin
	-- 1-2 DAYS
	INSERT INTO translation (language, text)
	VALUES
	('en','1-2 Days')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','1-2 Tage')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','1-2 Days.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','1-2 Tage.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO user_workout_per_week_enum (value, index)
	VALUES ('1-2_DAYS',0)
	RETURNING id INTO user_workout_per_week_enum_id;
 
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_translation_id);
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_translation_id);
	
	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_desc_translation_id);
	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_desc_translation_id);

	-- 2-4 Days
	INSERT INTO translation (language, text)
	VALUES
	('en','2-4 Days')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','2-4 Tage')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','2-4 Days.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','2-4 Tage.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO user_workout_per_week_enum (value, index)
	VALUES ('2-4_DAYS', 1)
	RETURNING id INTO user_workout_per_week_enum_id;
 
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_translation_id);
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_translation_id);

	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_desc_translation_id);
	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_desc_translation_id);

	-- 4-7 Days
	INSERT INTO translation (language, text)
	VALUES
	('en','4-7 Days')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','4-7 Tage')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','4-7 Days.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','4-7 Tage.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO user_workout_per_week_enum (value, index)
	VALUES ('4-7_DAYS', 2)
	RETURNING id INTO user_workout_per_week_enum_id;
 
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_translation_id);
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_translation_id);

	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_desc_translation_id);
	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_desc_translation_id);

end $$