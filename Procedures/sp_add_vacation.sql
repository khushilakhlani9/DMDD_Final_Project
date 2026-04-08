CREATE OR REPLACE PROCEDURE sp_add_vacation (
    p_doctor_id     IN NUMBER,
    p_start_date    IN DATE,
    p_end_date      IN DATE,
    p_reason        IN VARCHAR2
) AS
    v_doctor_count    NUMBER;
    v_conflict_count  NUMBER;
BEGIN
    -- Check doctor exists
    SELECT COUNT(*) INTO v_doctor_count FROM doctor WHERE doctor_id = p_doctor_id;
    IF v_doctor_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20030, 'Doctor does not exist.');
    END IF;

    -- Validate dates
    IF p_end_date < p_start_date THEN
        RAISE_APPLICATION_ERROR(-20031, 'End date cannot be before start date.');
    END IF;

    -- Check if any appointments exist during vacation period
    SELECT COUNT(*) INTO v_conflict_count
    FROM appointment
    WHERE doctor_id = p_doctor_id
      AND appointment_date BETWEEN p_start_date AND p_end_date
      AND status = 'Scheduled';

    IF v_conflict_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20032, 'Cannot add vacation. Doctor has ' || v_conflict_count || ' scheduled appointment(s) during this period. Cancel or reschedule them first.');
    END IF;

    -- Insert vacation
    INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason)
    VALUES (p_doctor_id, p_start_date, p_end_date, p_reason);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Vacation added for Doctor ID ' || p_doctor_id || ' from ' || p_start_date || ' to ' || p_end_date || '.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/