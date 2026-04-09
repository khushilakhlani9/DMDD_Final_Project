-- =============================================
-- SECURITY & ROLES SETUP
-- =============================================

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
    SELECT COUNT(*) INTO v_dept_count FROM department WHERE dept_id = p_dept_id;
    IF v_dept_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Department does not exist.');
    END IF;
    SELECT COUNT(*) INTO v_spec_count FROM specialization WHERE spec_id = p_spec_id;
    IF v_spec_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Specialization does not exist.');
    END IF;
    SELECT COUNT(*) INTO v_email_count FROM doctor WHERE email = p_email;
    IF v_email_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'A doctor with this email already exists.');
    END IF;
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
    SELECT COUNT(*) INTO v_doctor_count FROM doctor WHERE doctor_id = p_doctor_id;
    IF v_doctor_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Doctor does not exist.');
    END IF;
    IF p_dept_id IS NOT NULL THEN
        SELECT COUNT(*) INTO v_dept_count FROM department WHERE dept_id = p_dept_id;
        IF v_dept_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20011, 'Department does not exist.');
        END IF;
    END IF;
    IF p_spec_id IS NOT NULL THEN
        SELECT COUNT(*) INTO v_spec_count FROM specialization WHERE spec_id = p_spec_id;
        IF v_spec_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20012, 'Specialization does not exist.');
        END IF;
    END IF;
    IF p_email IS NOT NULL THEN
        SELECT COUNT(*) INTO v_email_count FROM doctor WHERE email = p_email AND doctor_id != p_doctor_id;
        IF v_email_count > 0 THEN
            RAISE_APPLICATION_ERROR(-20013, 'Another doctor already has this email.');
        END IF;
    END IF;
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

CREATE OR REPLACE PROCEDURE sp_manage_schedule (
    p_doctor_id     IN NUMBER,
    p_day_of_week   IN VARCHAR2,
    p_start_time    IN TIMESTAMP,
    p_end_time      IN TIMESTAMP
) AS
    v_doctor_count  NUMBER;
    v_overlap_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_doctor_count FROM doctor WHERE doctor_id = p_doctor_id;
    IF v_doctor_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20020, 'Doctor does not exist.');
    END IF;
    IF p_end_time <= p_start_time THEN
        RAISE_APPLICATION_ERROR(-20021, 'End time must be after start time.');
    END IF;
    SELECT COUNT(*) INTO v_overlap_count
    FROM doctor_schedule
    WHERE doctor_id = p_doctor_id
      AND day_of_week = p_day_of_week
      AND p_start_time < end_time
      AND p_end_time > start_time;
    IF v_overlap_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20022, 'Schedule overlaps with an existing schedule for this doctor on ' || p_day_of_week || '.');
    END IF;
    INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time)
    VALUES (p_doctor_id, p_day_of_week, p_start_time, p_end_time);
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Schedule added for Doctor ID ' || p_doctor_id || ' on ' || p_day_of_week || '.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

CREATE OR REPLACE PROCEDURE sp_add_vacation (
    p_doctor_id     IN NUMBER,
    p_start_date    IN DATE,
    p_end_date      IN DATE,
    p_reason        IN VARCHAR2
) AS
    v_doctor_count    NUMBER;
    v_conflict_count  NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_doctor_count FROM doctor WHERE doctor_id = p_doctor_id;
    IF v_doctor_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20030, 'Doctor does not exist.');
    END IF;
    IF p_end_date < p_start_date THEN
        RAISE_APPLICATION_ERROR(-20031, 'End date cannot be before start date.');
    END IF;
    SELECT COUNT(*) INTO v_conflict_count
    FROM appointment
    WHERE doctor_id = p_doctor_id
      AND appointment_date BETWEEN p_start_date AND p_end_date
      AND status = 'Scheduled';
    IF v_conflict_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20032, 'Cannot add vacation. Doctor has ' || v_conflict_count || ' scheduled appointment(s) during this period.');
    END IF;
    INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason)
    VALUES (p_doctor_id, p_start_date, p_end_date, p_reason);
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Vacation added for Doctor ID ' || p_doctor_id);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

CREATE OR REPLACE FUNCTION fn_is_doctor_available (
    p_doctor_id     IN NUMBER,
    p_date          IN DATE,
    p_time          IN TIMESTAMP
) RETURN VARCHAR2
AS
    v_vacation_count  NUMBER;
    v_schedule_count  NUMBER;
    v_appt_count      NUMBER;
    v_day_name        VARCHAR2(10);
BEGIN
    v_day_name := TRIM(TO_CHAR(p_date, 'Day'));
    SELECT COUNT(*) INTO v_vacation_count
    FROM doctor_vacation
    WHERE doctor_id = p_doctor_id
      AND p_date BETWEEN start_date AND end_date;
    IF v_vacation_count > 0 THEN
        RETURN 'NOT AVAILABLE - Doctor is on vacation.';
    END IF;
    SELECT COUNT(*) INTO v_schedule_count
    FROM doctor_schedule
    WHERE doctor_id = p_doctor_id
      AND day_of_week = v_day_name
      AND p_time >= start_time
      AND p_time < end_time;
    IF v_schedule_count = 0 THEN
        RETURN 'NOT AVAILABLE - Doctor does not work at this day/time.';
    END IF;
    SELECT COUNT(*) INTO v_appt_count
    FROM appointment
    WHERE doctor_id = p_doctor_id
      AND appointment_date = p_date
      AND status = 'Scheduled';
    IF v_appt_count >= 5 THEN
        RETURN 'NOT AVAILABLE - Doctor has reached max 5 appointments for this day.';
    END IF;
    RETURN 'AVAILABLE';
END;
/

-- =============================================
-- CREATE ROLES
-- =============================================

BEGIN
    EXECUTE IMMEDIATE 'CREATE ROLE hospital_admin';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'CREATE ROLE hospital_operator';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

-- =============================================
-- ADMIN ROLE: Full Access
-- =============================================
GRANT SELECT, INSERT, UPDATE, DELETE ON specialization TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON doctor TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON doctor_schedule TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON doctor_vacation TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON patient TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON insurance TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON appointment TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON appointment_history TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON room TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON bed TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON admission TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON prescription TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON prescription_detail TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON billing TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_role TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_user TO hospital_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON staff TO hospital_admin;

-- =============================================
-- OPERATOR ROLE: SELECT + EXECUTE Only
-- =============================================
GRANT SELECT ON specialization TO hospital_operator;
GRANT SELECT ON department TO hospital_operator;
GRANT SELECT ON doctor TO hospital_operator;
GRANT SELECT ON doctor_schedule TO hospital_operator;
GRANT SELECT ON doctor_vacation TO hospital_operator;
GRANT SELECT ON patient TO hospital_operator;
GRANT SELECT ON insurance TO hospital_operator;
GRANT SELECT ON appointment TO hospital_operator;
GRANT SELECT ON appointment_history TO hospital_operator;
GRANT SELECT ON room TO hospital_operator;
GRANT SELECT ON bed TO hospital_operator;
GRANT SELECT ON admission TO hospital_operator;
GRANT SELECT ON prescription TO hospital_operator;
GRANT SELECT ON prescription_detail TO hospital_operator;
GRANT SELECT ON billing TO hospital_operator;
GRANT SELECT ON payment TO hospital_operator;
GRANT SELECT ON user_role TO hospital_operator;
GRANT SELECT ON system_user TO hospital_operator;
GRANT SELECT ON staff TO hospital_operator;

-- =============================================
-- EXECUTE GRANTS ON PROCEDURES
-- =============================================
GRANT EXECUTE ON sp_add_doctor TO hospital_admin;
GRANT EXECUTE ON sp_update_doctor TO hospital_admin;
GRANT EXECUTE ON sp_manage_schedule TO hospital_admin;
GRANT EXECUTE ON sp_add_vacation TO hospital_admin;

GRANT EXECUTE ON sp_add_doctor TO hospital_operator;
GRANT EXECUTE ON sp_update_doctor TO hospital_operator;
GRANT EXECUTE ON sp_manage_schedule TO hospital_operator;
GRANT EXECUTE ON sp_add_vacation TO hospital_operator;