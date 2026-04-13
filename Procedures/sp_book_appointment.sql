CREATE OR REPLACE PROCEDURE sp_book_appointment (
    p_patient_id    IN NUMBER,
    p_doctor_id     IN NUMBER,
    p_date          IN DATE,
    p_time          IN TIMESTAMP,
    p_reason        IN VARCHAR2
) AS
    v_availability  VARCHAR2(200);
    v_duplicate     NUMBER;
BEGIN
    -- Check doctor availability using our function
    v_availability := fn_is_doctor_available(p_doctor_id, p_date, p_time);
    
    IF v_availability != 'AVAILABLE' THEN
        RAISE_APPLICATION_ERROR(-20050, v_availability);
    END IF;

    -- Check for duplicate booking (same doctor, same date, same time)
    SELECT COUNT(*) INTO v_duplicate
    FROM appointment
    WHERE doctor_id = p_doctor_id
      AND appointment_date = p_date
      AND appointment_time = p_time
      AND status = 'Scheduled';

    IF v_duplicate > 0 THEN
        RAISE_APPLICATION_ERROR(-20051, 'Duplicate booking: Doctor already has an appointment at this date and time.');
    END IF;

    -- Book the appointment
    INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason)
    VALUES (p_patient_id, p_doctor_id, p_date, p_time, 'Scheduled', p_reason);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Appointment booked successfully for Patient ' || p_patient_id || ' with Doctor ' || p_doctor_id);

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/