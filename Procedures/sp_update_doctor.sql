CREATE OR REPLACE PROCEDURE sp_update_doctor (
    p_doctor_id     IN NUMBER,
    p_first_name    IN VARCHAR2 DEFAULT NULL,
    p_last_name     IN VARCHAR2 DEFAULT NULL,
    p_dept_id       IN NUMBER DEFAULT NULL,
    p_spec_id       IN NUMBER DEFAULT NULL,
    p_phone         IN VARCHAR2 DEFAULT NULL,
    p_email         IN VARCHAR2 DEFAULT NULL
) AS
    v_doctor_count  NUMBER;
    v_dept_count    NUMBER;
    v_spec_count    NUMBER;
    v_email_count   NUMBER;
BEGIN
    -- Check doctor exists
    SELECT COUNT(*) INTO v_doctor_count FROM doctor WHERE doctor_id = p_doctor_id;
    IF v_doctor_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Doctor does not exist.');
    END IF;

    -- If changing department, validate it exists
    IF p_dept_id IS NOT NULL THEN
        SELECT COUNT(*) INTO v_dept_count FROM department WHERE dept_id = p_dept_id;
        IF v_dept_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20011, 'Department does not exist.');
        END IF;
    END IF;

    -- If changing specialization, validate it exists
    IF p_spec_id IS NOT NULL THEN
        SELECT COUNT(*) INTO v_spec_count FROM specialization WHERE spec_id = p_spec_id;
        IF v_spec_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20012, 'Specialization does not exist.');
        END IF;
    END IF;

    -- If changing email, check for duplicates
    IF p_email IS NOT NULL THEN
        SELECT COUNT(*) INTO v_email_count FROM doctor WHERE email = p_email AND doctor_id != p_doctor_id;
        IF v_email_count > 0 THEN
            RAISE_APPLICATION_ERROR(-20013, 'Another doctor already has this email.');
        END IF;
    END IF;

    -- Update only the fields that are provided
    UPDATE doctor SET
        first_name = NVL(p_first_name, first_name),
        last_name  = NVL(p_last_name, last_name),
        dept_id    = NVL(p_dept_id, dept_id),
        spec_id    = NVL(p_spec_id, spec_id),
        phone      = NVL(p_phone, phone),
        email      = NVL(p_email, email)
    WHERE doctor_id = p_doctor_id;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Doctor ID ' || p_doctor_id || ' updated successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/