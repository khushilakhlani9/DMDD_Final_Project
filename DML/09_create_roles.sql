BEGIN
    -- Grant to hospital_admin
    FOR t IN (SELECT table_name FROM user_tables) LOOP
        EXECUTE IMMEDIATE 'GRANT SELECT, INSERT, UPDATE, DELETE ON ' 
            || t.table_name || ' TO HOSPITAL_ADMIN';
    END LOOP;
    
    -- Grant to hospital_operator
    FOR t IN (SELECT table_name FROM user_tables) LOOP
        EXECUTE IMMEDIATE 'GRANT SELECT ON ' 
            || t.table_name || ' TO HOSPITAL_OPERATOR';
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Grants applied successfully.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/