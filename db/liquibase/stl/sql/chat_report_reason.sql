
do $$
        DECLARE translation_id translation.id%TYPE;
        DECLARE chat_report_reason_id chat_report_reason.id%TYPE;
        DECLARE translation_id translation.id%TYPE;
	DECLARE translation_id_2 translation.id%TYPE;
	DECLARE chat_report_reason_id chat_report_reason.id%TYPE;
	
begin
        INSERT INTO translation (language, text)
	VALUES
	('en','Others')
	RETURNING id INTO translation_id;
        INSERT INTO translation (language, text)
	VALUES
	('de','Andere')
	RETURNING id INTO translation_id_2;
	
	INSERT INTO chat_report_reason (value, index)
	VALUES ('OTHERS',7)
	RETURNING id INTO chat_report_reason_id;
	
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id);
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id_2);
	  
	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Spam')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Spam')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO chat_report_reason (value, index)
	VALUES ('Spam',0)
	RETURNING id INTO chat_report_reason_id;
 
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id);
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Hate Speech or symbols')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hassrede oder Symbole')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO chat_report_reason (value, index)
	VALUES ('HATE_SPEECH',1)
	RETURNING id INTO chat_report_reason_id;
 
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id);
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id_2);
 
	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Harassment or bullying')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Belästigung oder Mobbing')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO chat_report_reason (value, index)
	VALUES ('HARASSMENT',2)
	RETURNING id INTO chat_report_reason_id;
 
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id);
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id_2);
 
	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Others')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Andere')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO chat_report_reason (value, index)
	VALUES ('OTHERS',3)
	RETURNING id INTO chat_report_reason_id;
 
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id);
	INSERT INTO chat_report_reason_display_name_translation (chat_report_reason_id, translation_id)
	VALUES (chat_report_reason_id,translation_id_2);
 end $$
