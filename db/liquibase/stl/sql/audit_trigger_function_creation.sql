CREATE OR REPLACE FUNCTION audit_trigger() RETURNS TRIGGER AS $$
DECLARE
    new_data jsonb;
    old_data jsonb;
    new_values jsonb;
    old_values jsonb;
    user_id TEXT;
    audit_log_id UUID;
    key TEXT;
    version INT;
    version_column_exists BOOLEAN;
    primary_key_exists BOOLEAN;
    table_id TEXT := '';
    column_value TEXT;
    col_name TEXT;
    row_id_derivative_col TEXT := '';
    last_modified_by_exists BOOLEAN;
    last_modified_by VARCHAR := '';
BEGIN
    user_id := current_setting('audit.user_id', true);
    IF user_id IS NULL THEN
        user_id := current_user;
    END IF;

    SELECT EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_name = TG_TABLE_NAME::VARCHAR
        AND column_name = 'last_modified_by'
    ) INTO last_modified_by_exists;

    new_values := '{}';
    old_values := '{}';

    IF TG_OP = 'INSERT' THEN
        new_data := to_jsonb(NEW);
        new_values := new_data;

        IF last_modified_by_exists THEN
            IF NEW.last_modified_by IS NOT NULL THEN
                last_modified_by := NEW.last_modified_by;
            END IF;
        END IF;


    ELSIF TG_OP = 'UPDATE' THEN
        new_data := to_jsonb(NEW);
        old_data := to_jsonb(OLD);

        IF last_modified_by_exists THEN
            IF NEW.last_modified_by IS NOT NULL THEN
                last_modified_by := NEW.last_modified_by;
            END IF;
        END IF;

        FOR key IN SELECT jsonb_object_keys(new_data) INTERSECT SELECT jsonb_object_keys(old_data)
        LOOP
            IF new_data ->> key != old_data ->> key THEN
                new_values := new_values || jsonb_build_object(key, new_data ->> key);
                old_values := old_values || jsonb_build_object(key, old_data ->> key);
            END IF;
        END LOOP;

    ELSIF TG_OP = 'DELETE' THEN
        old_data := to_jsonb(OLD);
        old_values := old_data;

        IF last_modified_by_exists THEN
            IF OLD.last_modified_by IS NOT NULL THEN
                last_modified_by := OLD.last_modified_by;
            END IF;
        END IF;

        FOR key IN SELECT jsonb_object_keys(old_data)
        LOOP
            old_values := old_values || jsonb_build_object(key, old_data ->> key);
        END LOOP;
    END IF;

    -- CHECK IF VERSION COLUMN EXISTS
    SELECT EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_name = TG_TABLE_NAME::VARCHAR
        AND column_name = 'version'
    ) INTO version_column_exists;

    SELECT EXISTS (
        SELECT 1
        FROM pg_index i
        JOIN pg_class c ON c.oid = i.indrelid
        JOIN pg_namespace n ON n.oid = c.relnamespace
        WHERE c.relname = TG_TABLE_NAME
        AND i.indisprimary
        AND n.nspname = 'public'
    ) INTO primary_key_exists;

    IF TG_OP = 'INSERT' OR TG_OP = 'UPDATE' THEN
        IF primary_key_exists THEN
            table_id := NEW.id::text;
            row_id_derivative_col = 'id';
        ELSE
            FOR col_name IN
                SELECT column_name
                FROM information_schema.columns
                WHERE table_name = TG_TABLE_NAME
            LOOP
                EXECUTE format('SELECT ($1).%I', col_name) INTO column_value USING NEW;
                table_id := table_id || COALESCE(column_value, '') || '-';
                row_id_derivative_col := row_id_derivative_col || COALESCE(col_name, '') || '-';
            END LOOP;
            table_id := rtrim(table_id, '-');
            row_id_derivative_col := rtrim(row_id_derivative_col, '-');
        END IF;

        INSERT INTO audit_log (table_name, row_id_derivative_column, row_id, operation_type, changed_by, old_value, new_value, changed_by_user)
        VALUES (TG_TABLE_NAME, row_id_derivative_col, table_id, TG_OP, user_id, old_values, new_values, last_modified_by) RETURNING id INTO audit_log_id;

        key := (SELECT string_agg(ky, ', ') FROM (SELECT jsonb_object_keys(new_values) AS ky) AS k);

        IF version_column_exists THEN
            version := NEW.version;
        ELSE
            SELECT COUNT(*) + 1 INTO version FROM audit_log WHERE row_id = table_id AND table_name = TG_TABLE_NAME;
        END IF;

        UPDATE audit_log SET columns_affected = key, row_version = version WHERE id = audit_log_id;
        RETURN NEW;

    ELSE
        IF primary_key_exists THEN
            table_id := OLD.id::text;
            row_id_derivative_col := 'id';
        ELSE
            FOR col_name IN
                SELECT column_name
                FROM information_schema.columns
                WHERE table_name = TG_TABLE_NAME
            LOOP
                EXECUTE format('SELECT ($1).%I', col_name) INTO column_value USING OLD;
                table_id := table_id || COALESCE(column_value, '') || '-';
                row_id_derivative_col := row_id_derivative_col || COALESCE(col_name, '') || '-';
            END LOOP;
            table_id := rtrim(table_id, '-');
            row_id_derivative_col := rtrim(row_id_derivative_col, '-');
        END IF;

        INSERT INTO audit_log (table_name, row_id_derivative_column, row_id, operation_type, changed_by, old_value, new_value, changed_by_user)
        VALUES (TG_TABLE_NAME, row_id_derivative_col, table_id, TG_OP, user_id, old_values, new_values, last_modified_by) RETURNING id INTO audit_log_id;

        key := (SELECT string_agg(ky, ', ') FROM (SELECT jsonb_object_keys(old_values) AS ky) AS k);

        IF version_column_exists THEN
            version := OLD.version::INT;
        ELSE
            SELECT COUNT(*) + 1 INTO version FROM audit_log WHERE row_id = table_id AND table_name = TG_TABLE_NAME;
        END IF;

        UPDATE audit_log SET columns_affected = key, row_version = version WHERE id = audit_log_id;
        RETURN OLD;
    END IF;
END;
$$ LANGUAGE plpgsql;
