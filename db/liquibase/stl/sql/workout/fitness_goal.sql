do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE fitness_goal_enum_id fitness_goal_enum.id%TYPE;
begin
	-- LOSE WEIGHT
	INSERT INTO translation (language, text)
	VALUES
	('en','Lose weight')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Abnehmen')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Lose weight.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Abnehmen.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO fitness_goal_enum (value, index)
	VALUES ('LOSE_WEIGHT',0)
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);
	
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);

	-- BUILD MUSCLE
	INSERT INTO translation (language, text)
	VALUES
	('en','Build muscle')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Muskelaufbau')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Build muscle.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Muskelaufbau.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO fitness_goal_enum (value, index)
	VALUES ('BUILD_MUSCLE', 1)
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);

	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);

	-- STAY FIT
	INSERT INTO translation (language, text)
	VALUES
	('en','Stay fit')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Fit bleiben')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Stay fit.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Fit bleiben.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO fitness_goal_enum (value, index)
	VALUES ('STAY_FIT', 2)
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);

	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);

	-- IMPROVE FLEXIBILITY
	INSERT INTO translation (language, text)
	VALUES
	('en','Improve flexibility')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Beweglichkeit')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Improve flexibility.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Beweglichkeit.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO fitness_goal_enum (value, index)
	VALUES ('IMPROVE_FLEXIBILITY', 3)
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);

	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);


	-- IMPROVE ENDURANCE
	INSERT INTO translation (language, text)
	VALUES
	('en','Improve endurance')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Ausdauer verbessern')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Improve endurance.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Ausdauer verbessern.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO fitness_goal_enum (value, index)
	VALUES ('IMPROVE_ENDURANCE', 4)
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);

	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);

end $$