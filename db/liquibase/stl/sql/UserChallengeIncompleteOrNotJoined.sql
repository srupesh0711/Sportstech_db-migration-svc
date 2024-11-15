DO $$
DECLARE
    c_name TEXT;
    cid INT;
    v_name TEXT;
BEGIN
    -- First loop: iterate over condition names
    FOR c_name IN
        SELECT * FROM (VALUES ('Has Incomplete or Not Joined Current Active Challenge')) AS values_table(value)
    LOOP
        -- Insert into condition table and capture the ID
        INSERT INTO condition (name, created_by, created_date, last_modified_by, last_modified_date, version)
        VALUES(c_name, '100001', CURRENT_TIMESTAMP, '100001', CURRENT_TIMESTAMP, 0)
        RETURNING id INTO cid;
 
        -- Second loop: dynamically select corresponding values and insert into condition_value table
        FOR v_name IN
            EXECUTE format(
                'SELECT %I FROM (VALUES (''Has Incomplete or Not Joined Current Active Challenge'')) AS values_table(has_incomplete_or_not_joined_challenge)', 
                'has_incomplete_or_not_joined_challenge'
            )
        LOOP
            -- Insert values into condition_value table
            INSERT INTO condition_value (value, condition_id, created_by, created_date, last_modified_by, last_modified_date, version)
            VALUES (v_name, cid, '100001', CURRENT_TIMESTAMP, '100001', CURRENT_TIMESTAMP, 0);
        END LOOP;
    END LOOP;
END $$;
