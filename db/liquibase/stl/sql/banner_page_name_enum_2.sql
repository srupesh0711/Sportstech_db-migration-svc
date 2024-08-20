do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE banner_page_name_enum_id banner_page_name_enum.id%TYPE;
begin
	--URL
	INSERT INTO translation (language, text)
	VALUES
	('en','URL')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','URL')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','URL.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','URL.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('URL', 23)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

end $$
