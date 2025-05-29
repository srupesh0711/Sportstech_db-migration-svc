do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE fitness_goal_enum_id fitness_goal_enum.id%TYPE;
begin

	-- BUILD MUSCLE & STRENGTH
	INSERT INTO translation (language, text)
	VALUES
	('en','Build muscle & strength')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Muskel- & Kraftaufbau')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Build muscle & strength.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Muskel- & Kraftaufbau.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO fitness_goal_enum (value, index, active)
	VALUES ('BUILD_MUSCLE_STRENGTH', 1, true)	
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);

	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);

	-- INCREASE FLEXIBILITY & MOBILITY
	INSERT INTO translation (language, text)
	VALUES
	('en','Increase flexibility & mobility')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Mehr Beweglichkeit')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Increase flexibility & strength.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Mehr Beweglichkeit.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO fitness_goal_enum (value, index, active)
	VALUES ('INCREASE_FLEXIBILITY_MOBILITY', 2, true)
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);

	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);

	-- BOOST STAMINA & ENDURANCE
	INSERT INTO translation (language, text)
	VALUES
	('en','Boost stamina & endurance')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Ausdauer verbessern')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Boost stamina & endurance.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Ausdauer verbessern.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO fitness_goal_enum (value, index, active)
	VALUES ('BOOST_STAMINA_ENDURANCE', 3, true)
	RETURNING id INTO fitness_goal_enum_id;
 
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_translation_id);
	INSERT INTO fitness_goal_enum_display_name_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_translation_id);

	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, en_desc_translation_id);
	INSERT INTO fitness_goal_enum_description_translation (fitness_goal_enum_id, translation_id)
	VALUES (fitness_goal_enum_id, de_desc_translation_id);
	
	-- IMPROVE OVERAL HEALTH
	INSERT INTO translation (language, text)
	VALUES
	('en','Improve overall health')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Fit bleiben')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Improve overall health.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Fit bleiben.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO fitness_goal_enum (value, index, active)
	VALUES ('IMPROVE_OVERALL_HEALTH', 4, true)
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
