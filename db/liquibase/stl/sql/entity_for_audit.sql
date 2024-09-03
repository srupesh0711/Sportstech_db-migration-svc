--SELECT table_name from information_schema.tables WHERE table_schema = 'public';
DO $$
DECLARE
    entity TEXT;
    index INT := 0;
    entity_for_audit_id INT;
    dnt_en INT;
    dnt_de INT;
    dt_en INT;
    dt_de INT;
BEGIN
	FOR entity IN SELECT table_name FROM information_schema.tables WHERE table_schema = 'public'
    LOOP
	INSERT INTO entity_for_audit (value, index, core_entity) VALUES(entity, index, FALSE) RETURNING id INTO entity_for_audit_id;
	INSERT INTO translation (version,language,text) VALUES(0,'en', CONCAT(entity, ' entity table name for English')) RETURNING id INTO dt_en;
	INSERT INTO entity_for_audit_description_translation (entity_for_audit_id, translation_id) VALUES(entity_for_audit_id, dt_en);
	INSERT INTO translation (version,language,text) VALUES(0,'de', CONCAT(entity, ' entity table name for German')) RETURNING id INTO dt_de;
	INSERT INTO entity_for_audit_description_translation (entity_for_audit_id, translation_id) VALUES(entity_for_audit_id, dt_de);
INSERT INTO translation (version,language,text) VALUES(0,'en', entity) RETURNING id INTO dnt_en;
	INSERT INTO entity_for_audit_display_name_translation (entity_for_audit_id, translation_id) VALUES(entity_for_audit_id, dnt_en);
	INSERT INTO translation (version,language,text) VALUES(0,'de', entity) RETURNING id INTO dnt_de;
	INSERT INTO entity_for_audit_display_name_translation (entity_for_audit_id, translation_id) VALUES(entity_for_audit_id, dnt_de);
    index := index + 1;
    END LOOP;
END $$;
