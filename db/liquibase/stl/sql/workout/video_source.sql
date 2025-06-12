do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE video_source_id video_source.id%TYPE;
begin
	--HYPERHUMAN
	INSERT INTO translation (language, text)
	VALUES
	('en','Hyperhuman')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hyperhuman')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Hyperhuman video source')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hyperhuman video source')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO video_source (value, index)
	VALUES ('HYPERHUMAN',0)
	RETURNING id INTO video_source_id;
 
	INSERT INTO video_source_display_name_translation (video_source_id, translation_id)
	VALUES (video_source_id, en_translation_id);
	INSERT INTO video_source_display_name_translation (video_source_id, translation_id)
	VALUES (video_source_id, de_translation_id);
	
	INSERT INTO video_source_description_translation (video_source_id, translation_id)
	VALUES (video_source_id, en_desc_translation_id);
	INSERT INTO video_source_description_translation (video_source_id, translation_id)
	VALUES (video_source_id, de_desc_translation_id);

end $$