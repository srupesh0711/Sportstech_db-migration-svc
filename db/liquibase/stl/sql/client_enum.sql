do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE client_enum_id client_enum.id%TYPE;
begin
	-- CMS
	INSERT INTO translation (language, text)
	VALUES
	('en','Content Management System')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Content Management System')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('CMS',0)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);

	-- STLANDROID
	INSERT INTO translation (language, text)
	VALUES
	('en','Sportstech Live (Android)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sportstech Live (Android)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('STLANDROID', 1)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);

	-- STLIOS
	INSERT INTO translation (language, text)
	VALUES
	('en','Sportstech Live (IOS)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sportstech Live (IOS)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('STLIOS', 2)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);

	-- SBIKE
	INSERT INTO translation (language, text)
	VALUES
	('en','Sportstech Live (sBike)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Sportstech Live (sBike)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('SBIKE', 3)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
end $$