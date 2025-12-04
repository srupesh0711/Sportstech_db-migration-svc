INSERT INTO os_cb_sales_channel_enum (value, index) VALUES
('CH', 4),
('FR', 5),
('ES', 6),
('IT', 7);

do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE client_enum_id client_enum.id%TYPE;
begin
-- 	Austria
	INSERT INTO translation (language, text)
	VALUES
	('en','Online Shop (Austria)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Online Shop (Austria)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('ONLINE_SHOP_AT', 10)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
-- 	Germany
	INSERT INTO translation (language, text)
	VALUES
	('en','Online Shop (Germany)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Online Shop (Germany)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('ONLINE_SHOP_DE', 11)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
-- 	Switzerland
	INSERT INTO translation (language, text)
	VALUES
	('en','Online Shop (Switzerland)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Online Shop (Switzerland)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('ONLINE_SHOP_CH', 12)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
-- 	France
	INSERT INTO translation (language, text)
	VALUES
	('en','Online Shop (France)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Online Shop (France)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('ONLINE_SHOP_FR', 13)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
-- 	Spain
	INSERT INTO translation (language, text)
	VALUES
	('en','Online Shop (Spain)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Online Shop (Spain)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('ONLINE_SHOP_ES', 14)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
-- 	Italy
	INSERT INTO translation (language, text)
	VALUES
	('en','Online Shop (Italy)')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Online Shop (Italy)')
	RETURNING id INTO de_translation_id;
 
	INSERT INTO client_enum (value, index)
	VALUES ('ONLINE_SHOP_IT', 15)
	RETURNING id INTO client_enum_id;
 
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, en_translation_id);
	INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id)
	VALUES (client_enum_id, de_translation_id);
end $$