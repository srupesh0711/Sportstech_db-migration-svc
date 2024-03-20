do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE training_type_enum_id training_type_enum.id%TYPE;
begin
	-- CARDIO
	INSERT INTO translation (language, text)
	VALUES
	('en','Cardio')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Ausdauertraining')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Cardio.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Ausdauertraining.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO training_type_enum (value, index)
	VALUES ('CARDIO',0)
	RETURNING id INTO training_type_enum_id;
 
	INSERT INTO training_type_enum_display_name_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, en_translation_id);
	INSERT INTO training_type_enum_display_name_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, de_translation_id);
	
	INSERT INTO training_type_enum_description_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, en_desc_translation_id);
	INSERT INTO training_type_enum_description_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, de_desc_translation_id);

	-- STRENGTH
	INSERT INTO translation (language, text)
	VALUES
	('en','Strength')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Krafttraining')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Strength.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Krafttraining.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO training_type_enum (value, index)
	VALUES ('STRENGTH', 1)
	RETURNING id INTO training_type_enum_id;
 
	INSERT INTO training_type_enum_display_name_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, en_translation_id);
	INSERT INTO training_type_enum_display_name_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, de_translation_id);

	INSERT INTO training_type_enum_description_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, en_desc_translation_id);
	INSERT INTO training_type_enum_description_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, de_desc_translation_id);

	-- FLEXIBILITY
	INSERT INTO translation (language, text)
	VALUES
	('en','Flexibility')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Beweglichkeitstraining')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Flexibility.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Beweglichkeitstraining.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO training_type_enum (value, index)
	VALUES ('FLEXIBILITY', 2)
	RETURNING id INTO training_type_enum_id;
 
	INSERT INTO training_type_enum_display_name_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, en_translation_id);
	INSERT INTO training_type_enum_display_name_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, de_translation_id);

	INSERT INTO training_type_enum_description_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, en_desc_translation_id);
	INSERT INTO training_type_enum_description_translation (training_type_enum_id, translation_id)
	VALUES (training_type_enum_id, de_desc_translation_id);

end $$