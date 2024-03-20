do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE fitness_level_enum_id fitness_level_enum.id%TYPE;
begin
	--BEGINNER
	INSERT INTO translation (language, text)
	VALUES
	('en','Beginner')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Anfänger')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','You are still in the process of learning the basic techniques.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Du bist noch dabei, die Grundtechniken zu erlernen.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO fitness_level_enum (value, index)
	VALUES ('BEGINNER',0)
	RETURNING id INTO fitness_level_enum_id;
 
	INSERT INTO fitness_level_enum_display_name_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, en_translation_id);
	INSERT INTO fitness_level_enum_display_name_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, de_translation_id);
	
	INSERT INTO fitness_level_enum_description_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, en_desc_translation_id);
	INSERT INTO fitness_level_enum_description_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, de_desc_translation_id);

	-- INTERMEDIATE
	INSERT INTO translation (language, text)
	VALUES
	('en','Intermediate')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Fortgeschritten')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','You confidently and correctly perform most exercises.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Du beherrschst die meisten Übungen sicher und korrekt.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO fitness_level_enum (value, index)
	VALUES ('INTERMEDIATE', 1)
	RETURNING id INTO fitness_level_enum_id;
 
	INSERT INTO fitness_level_enum_display_name_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, en_translation_id);
	INSERT INTO fitness_level_enum_display_name_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, de_translation_id);

	INSERT INTO fitness_level_enum_description_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, en_desc_translation_id);
	INSERT INTO fitness_level_enum_description_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, de_desc_translation_id);

	-- ADVANCED
	INSERT INTO translation (language, text)
	VALUES
	('en','Advanced')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Profi')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','You can perform advacned exercises with precision.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Du kannst fortgeschrittene Übungen präzise ausführen.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO fitness_level_enum (value, index)
	VALUES ('ADVANCED', 2)
	RETURNING id INTO fitness_level_enum_id;
 
	INSERT INTO fitness_level_enum_display_name_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, en_translation_id);
	INSERT INTO fitness_level_enum_display_name_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, de_translation_id);

	INSERT INTO fitness_level_enum_description_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, en_desc_translation_id);
	INSERT INTO fitness_level_enum_description_translation (fitness_level_enum_id, translation_id)
	VALUES (fitness_level_enum_id, de_desc_translation_id);

end $$