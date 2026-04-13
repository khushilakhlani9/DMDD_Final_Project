CREATE OR REPLACE PROCEDURE sp_update_appointment_status (
    p_appointment_id    IN NUMBER,
    p_new_status        IN VARCHAR2,
    p_changed_by        IN VARCHAR2
) AS
    v_appt_count    NUMBER;
    v_old_date      DATE;
    v_old_time      TIMESTAMP;
    v_old_status    VARCHAR2(20);
BEGIN
    -- Check appointment exists
    SELECT COUNT(*) INTO v_appt_count FROM appointment WHERE appointment_id = p_appointment_id;
    IF v_appt_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20060, 'Appointment does not exist.');
    END IF;

    -- Get current values for history
    SELECT appointment_date, appointment_time, status
    INTO v_old_date, v_old_time, v_old_status
    FROM appointment
    WHERE appointment_id = p_appointment_id;

    -- Validate status transition
    IF v_old_status = v_new_status THEN
        RAISE_APPLICATION_ERROR(-20061, 'Appointment is already in ' || p_new_status || ' status.');
    END IF;

    -- Log history
    INSERT INTO appointment_history (appointment_id, previous_date, previous_time, previous_status, changed_at, changed_by)
    VALUES (p_appointment_id, v_old_date, v_old_time, v_old_status, CURRENT_TIMESTAMP, p_changed_by);

    -- Update status
    UPDATE appointment
    SET status = p_new_status,
        updated_at = CURRENT_TIMESTAMP
    WHERE appointment_id = p_appointment_id;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Appointment ' || p_appointment_id || ' status changed from ' || v_old_status || ' to ' || p_new_status);

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/