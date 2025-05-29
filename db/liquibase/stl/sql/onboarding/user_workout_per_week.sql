do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE user_workout_per_week_enum_id user_workout_per_week_enum.id%TYPE;
begin

	-- 3-4 Days
	INSERT INTO translation (language, text)
	VALUES
	('en','3-4 Days')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','3-4 Tage')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','3-4 Days.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','3-4 Tage.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO user_workout_per_week_enum (value, index, active)
	VALUES ('3-4_DAYS', 1, true)
	RETURNING id INTO user_workout_per_week_enum_id;
 
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_translation_id);
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_translation_id);

	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_desc_translation_id);
	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_desc_translation_id);

	-- 5-6 Days
	INSERT INTO translation (language, text)
	VALUES
	('en','5-6 Days')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','5-6 Tage')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','5-6 Days.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','5-6 Tage.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO user_workout_per_week_enum (value, index, active)
	VALUES ('5-6_DAYS', 2, true)
	RETURNING id INTO user_workout_per_week_enum_id;
 
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_translation_id);
	INSERT INTO user_workout_per_week_enum_display_name_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_translation_id);

	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, en_desc_translation_id);
	INSERT INTO user_workout_per_week_enum_description_translation (user_workout_per_week_enum_id, translation_id)
	VALUES (user_workout_per_week_enum_id, de_desc_translation_id);
	
        -- Daily Days
	INSERT INTO translation (language, text)
	VALUES
	('en','Daily')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Täglich')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Daily')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Täglich')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO user_workout_per_week_enum (value, index, active)
	VALUES ('DAILY', 3, true)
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
