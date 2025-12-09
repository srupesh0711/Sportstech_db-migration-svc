DO $$
DECLARE
   en_translation_id translation.id%TYPE;
   de_translation_id translation.id%TYPE;
   v_client_enum_id client_enum.id%TYPE;
   v_next_index integer;
BEGIN
   SELECT COALESCE(MAX(index), 0) + 1 INTO v_next_index FROM client_enum;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'STLANDROID') THEN
       INSERT INTO translation (language, text) VALUES ('en','Sportstech Live Android') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','Sportstech Live Android') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('STLANDROID', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;
   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'STLIOS') THEN
       INSERT INTO translation (language, text) VALUES ('en','Sportstech Live iOS') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','Sportstech Live iOS') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('STLIOS', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'SBIKE') THEN
       INSERT INTO translation (language, text) VALUES ('en','sBike') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','sBike') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('SBIKE', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'CMS') THEN
       INSERT INTO translation (language, text) VALUES ('en','CMS') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','CMS') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('CMS', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'ONLINE_SHOP') THEN
       INSERT INTO translation (language, text) VALUES ('en','Online Shop') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','Online Shop') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('ONLINE_SHOP', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'SROW') THEN
       INSERT INTO translation (language, text) VALUES ('en','Sportstech Live (sRow)') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','Sportstech Live (sRow)') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('SROW', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'WEB') THEN
       INSERT INTO translation (language, text) VALUES ('en','Web Platform') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','Web Plattform') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('WEB', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'SGYM_PRO') THEN
       INSERT INTO translation (language, text) VALUES ('en','sGym Pro') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','sGym Pro') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('SGYM_PRO', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'STREAD') THEN
       INSERT INTO translation (language, text) VALUES ('en','Sportstech Live (sTread)') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','Sportstech Live (sTread)') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('STREAD', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'F75') THEN
       INSERT INTO translation (language, text) VALUES ('en','F75 Bike') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','F75 Bike') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('F75', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;


   IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'AQUAELITE') THEN
       INSERT INTO translation (language, text) VALUES ('en','AquaElite') RETURNING id INTO en_translation_id;
       INSERT INTO translation (language, text) VALUES ('de','AquaElite') RETURNING id INTO de_translation_id;


       INSERT INTO client_enum (value, index) VALUES ('AQUAELITE', v_next_index) RETURNING id INTO v_client_enum_id;
       v_next_index := v_next_index + 1;


       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
       INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
   END IF;

END $$;