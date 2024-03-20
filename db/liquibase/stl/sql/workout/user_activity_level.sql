do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE user_activity_level_enum_id user_activity_level_enum.id%TYPE;
begin
	-- SITTING
	INSERT INTO translation (language, text)
	VALUES
	('en','Sitting')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Überwiegend sitzend')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Sitting.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Überwiegend sitzend.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO user_activity_level_enum (value, index)
	VALUES ('SITTING',0)
	RETURNING id INTO user_activity_level_enum_id;
 
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_translation_id);
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_translation_id);
	
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_desc_translation_id);
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_desc_translation_id);

	-- SITTING WALKING AND STANDING
	INSERT INTO translation (language, text)
	VALUES
	('en','Sitting, Walking & Standing')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sitzend und stehend')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Sitting, Walking & Standing.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sitzend und stehend.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO user_activity_level_enum (value, index)
	VALUES ('SITTING_WALKING_STANDING', 1)
	RETURNING id INTO user_activity_level_enum_id;
 
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_translation_id);
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_translation_id);

	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_desc_translation_id);
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_desc_translation_id);

	-- STABDING AND WALKING
	INSERT INTO translation (language, text)
	VALUES
	('en','Standing & Walking')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Stehend und gehend')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Standing & Walking.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Stehend und gehend.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO user_activity_level_enum (value, index)
	VALUES ('STANDING_WALKING', 2)
	RETURNING id INTO user_activity_level_enum_id;
 
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_translation_id);
	INSERT INTO user_activity_level_enum_display_name_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_translation_id);

	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, en_desc_translation_id);
	INSERT INTO user_activity_level_enum_description_translation (user_activity_level_enum_id, translation_id)
	VALUES (user_activity_level_enum_id, de_desc_translation_id);

	-- PHYSICALLY DEMANDING WORK
	INSERT INTO translation (language, text)
	VALUES
	('en','Physically Demanding Work')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Körperlich anstrengende Arbeit')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Physically Demanding Work.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Körperlich anstrengende Arbeit.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO user_activity_level_enum (value, index)
	VALUES ('PHYSICALLY_DEMANDING_WORK', 3)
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