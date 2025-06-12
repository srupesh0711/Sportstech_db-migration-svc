do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE control_flag_id control_flag.id%TYPE;
begin
	--HIDE_TIMER
	INSERT INTO translation (language, text)
	VALUES
	('en','Hide timer')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hide timer')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Hide timer')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hide timer')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO control_flag (value, index)
	VALUES ('HIDE_TIMER',0)
	RETURNING id INTO control_flag_id;
 
	INSERT INTO control_flag_display_name_translation (control_flag_id, translation_id)
	VALUES (control_flag_id, en_translation_id);
	INSERT INTO control_flag_display_name_translation (control_flag_id, translation_id)
	VALUES (control_flag_id, de_translation_id);
	
	INSERT INTO control_flag_description_translation (control_flag_id, translation_id)
	VALUES (control_flag_id, en_desc_translation_id);
	INSERT INTO control_flag_description_translation (control_flag_id, translation_id)
	VALUES (control_flag_id, de_desc_translation_id);

end $$