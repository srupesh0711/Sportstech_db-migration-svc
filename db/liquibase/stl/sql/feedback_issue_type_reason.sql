do $$
	DECLARE translation_id translation.id%TYPE;
	DECLARE translation_id_2 translation.id%TYPE;
	DECLARE issue_type_enum_id issue_type_enum.id%TYPE;
	DECLARE issue_reason_enum_id issue_reason_enum.id%TYPE;
begin
	-- inserting 
	INSERT INTO translation (language, text)
	VALUES
	('en','Hardware / Device')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hardware / Gerät')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO issue_type_enum (value, index)
	VALUES ('HARDWARE',0)
	RETURNING id INTO issue_type_enum_id;
 
	INSERT INTO issue_type_enum_display_name_translation (issue_type_enum_id, translation_id)
	VALUES (issue_type_enum_id,translation_id);
	INSERT INTO issue_type_enum_display_name_translation (issue_type_enum_id, translation_id)
	VALUES (issue_type_enum_id,translation_id_2);

    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Software / App')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Software / App')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO issue_type_enum (value, index)
	VALUES ('SOFTWARE',1)
	RETURNING id INTO issue_type_enum_id;
 
	INSERT INTO issue_type_enum_display_name_translation (issue_type_enum_id, translation_id)
	VALUES (issue_type_enum_id,translation_id);
	INSERT INTO issue_type_enum_display_name_translation (issue_type_enum_id, translation_id)
	VALUES (issue_type_enum_id,translation_id_2);


    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Feedback / Suggestion')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Feedback / Anregungen')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO issue_type_enum (value, index)
	VALUES ('FEEDBACK',2)
	RETURNING id INTO issue_type_enum_id;
 
	INSERT INTO issue_type_enum_display_name_translation (issue_type_enum_id, translation_id)
	VALUES (issue_type_enum_id,translation_id);
	INSERT INTO issue_type_enum_display_name_translation (issue_type_enum_id, translation_id)
	VALUES (issue_type_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES('de','Problem mit der Widerstandsfunktion')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Issue with the resistance')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('RESISTANCE_ISSUE',0,'HARDWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	--inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Fehler am Laufriemen oder der Lauffläche')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Running belt or running board issue')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('RUNNING_BELT_ISSUE',1,'HARDWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Knackgeräusche aus dem Tretlagerbereich')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Cracking noises from bottom bracket')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('CRACKING_NOISES',2,'HARDWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	--inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Error messages / technical problems')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('de','Fehlermeldungen / Technische Probleme')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('ERROR_TECHNICAL_PROBLEM',3,'HARDWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Sonstige Störungen')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Other device issues')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('OTHER_DEVICE_ISSUES',4,'HARDWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Bluetooth-Verbindung')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Bluetooth connection')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('BLUETOOTH_CONNECTION',5,'SOFTWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Videowiedergabe')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Video playback')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('VIDEO_PLAYBACK',6,'SOFTWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Konto und Profil')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Account and profile')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('ACCOUNT_AND_PROFILE',7,'SOFTWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Unstimmigkeiten in den Metriken')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Metrics inconsistency')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('METRICS_INCONSISTENCY',8,'SOFTWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Sonstige Störungen')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Other app issues')
	RETURNING id INTO translation_id_2;

	INSERT INTO issue_reason_enum (value, index, issue_type)
	VALUES ('OTHER_APP_ISSUES',9,'SOFTWARE')
	RETURNING id INTO issue_reason_enum_id;

	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id);
	
	INSERT INTO issue_reason_enum_display_name_translation (issue_reason_enum_id, translation_id)
	VALUES (issue_reason_enum_id,translation_id_2);

end $$
