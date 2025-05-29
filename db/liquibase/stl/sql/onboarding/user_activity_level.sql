do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE user_activity_level_enum_id user_activity_level_enum.id%TYPE;
begin
	-- SEDENTARY
	INSERT INTO translation (language, text)
	VALUES
	('en','Sedentary')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Überwiegend sitzend')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Sedentary.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Überwiegend sitzend.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO user_activity_level_enum (value, index, active)
	VALUES ('SEDENTARY', 0, true)
	RETURNING id INTO user_activity_level_enum_id;
 
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_translation_id);
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_translation_id);
	
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_desc_translation_id);
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_desc_translation_id);

	-- LIGHT PHYSICAL ACTIVITY
	INSERT INTO translation (language, text)
	VALUES
	('en','Light Physical Activity')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sitzend und stehend')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Light Physical Activity.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sitzend und stehend.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO user_activity_level_enum (value, index, active)
	VALUES ('LIGHT_PHYSICAL_ACTIVITY', 1, true)
	RETURNING id INTO user_activity_level_enum_id;
 
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_translation_id);
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_translation_id);

	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_desc_translation_id);
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_desc_translation_id);

	-- MODERATE PHYSICAL ACTIVITY
	INSERT INTO translation (language, text)
	VALUES
	('en','Moderate Physical Activity')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Stehend und gehend')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Moderate Physical Activity.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Stehend und gehend.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO user_activity_level_enum (value, index, active)
	VALUES ('MODERATE_PHYSICAL_ACTIVITY', 2, true)
	RETURNING id INTO user_activity_level_enum_id;
 
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_translation_id);
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_translation_id);

	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_desc_translation_id);
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_desc_translation_id);

	-- HIGHLY ACTIVE
	INSERT INTO translation (language, text)
	VALUES
	('en','Highly Active')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sehr aktiv')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Highly Active.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sehr aktiv.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO user_activity_level_enum (value, index, active)
	VALUES ('HIGHLY_ACTIVE', 3, true)
	RETURNING id INTO user_activity_level_enum_id;
 
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_translation_id);
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_translation_id);

	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_desc_translation_id);
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_desc_translation_id);

end $$
