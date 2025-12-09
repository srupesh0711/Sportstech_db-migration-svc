DO $$
DECLARE
   en_translation_id translation.id%TYPE;
   de_translation_id translation.id%TYPE;
   v_client_enum_id client_enum.id%TYPE;
   v_next_index integer;
BEGIN
   SELECT COALESCE(MAX(index), 0) + 1 INTO v_next_index FROM client_enum;
    IF NOT EXISTS (SELECT 1 FROM client_enum WHERE value = 'AQUAELITE') THEN
           INSERT INTO translation (language, text) VALUES ('en','AquaElite') RETURNING id INTO en_translation_id;
           INSERT INTO translation (language, text) VALUES ('de','AquaElite') RETURNING id INTO de_translation_id;


           INSERT INTO client_enum (value, index) VALUES ('AQUAELITE', v_next_index) RETURNING id INTO v_client_enum_id;
           v_next_index := v_next_index + 1;


           INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, en_translation_id);
           INSERT INTO client_enum_display_name_translation (client_enum_id, translation_id) VALUES (v_client_enum_id, de_translation_id);
       END IF;
END $$;