do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE client_enum_id client_enum.id%TYPE;
begin
	-- F75
	INSERT INTO translation (language, text)
	VALUES
	('en','F75')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','F75')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('F75', 8)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
end $$