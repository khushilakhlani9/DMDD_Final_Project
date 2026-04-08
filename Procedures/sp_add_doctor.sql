--PROCEDURES--

CREATE OR REPLACE PROCEDURE sp_add_doctor (
    p_first_name    IN VARCHAR2,
    p_last_name     IN VARCHAR2,
    p_dept_id       IN NUMBER,
    p_spec_id       IN NUMBER,
    p_phone         IN VARCHAR2,
    p_email         IN VARCHAR2
) AS
    v_dept_count    NUMBER;
    v_spec_count    NUMBER;
    v_email_count   NUMBER;
BEGIN
    -- Validate department exists
    SELECT COUNT(*) INTO v_dept_count FROM department WHERE dept_id = p_dept_id;
    IF v_dept_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Department does not exist.');
    END IF;

    -- Validate specialization exists
    SELECT COUNT(*) INTO v_spec_count FROM specialization WHERE spec_id = p_spec_id;
    IF v_spec_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Specialization does not exist.');
    END IF;

    -- Check for duplicate email
    SELECT COUNT(*) INTO v_email_count FROM doctor WHERE email = p_email;
    IF v_email_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'A doctor with this email already exists.');
    END IF;

    -- Insert the doctor
    INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email)
    VALUES (p_first_name, p_last_name, p_dept_id, p_spec_id, p_phone, p_email);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Doctor ' || p_first_name || ' ' || p_last_name || ' added successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/