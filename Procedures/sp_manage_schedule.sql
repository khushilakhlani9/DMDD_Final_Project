CREATE OR REPLACE PROCEDURE sp_manage_schedule (
    p_doctor_id     IN NUMBER,
    p_day_of_week   IN VARCHAR2,
    p_start_time    IN TIMESTAMP,
    p_end_time      IN TIMESTAMP
) AS
    v_doctor_count  NUMBER;
    v_overlap_count NUMBER;
BEGIN
    -- Check doctor exists
    SELECT COUNT(*) INTO v_doctor_count FROM doctor WHERE doctor_id = p_doctor_id;
    IF v_doctor_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20020, 'Doctor does not exist.');
    END IF;

    -- Validate end time is after start time
    IF p_end_time <= p_start_time THEN
        RAISE_APPLICATION_ERROR(-20021, 'End time must be after start time.');
    END IF;

    -- Check for overlapping schedule on the same day
    SELECT COUNT(*) INTO v_overlap_count
    FROM doctor_schedule
    WHERE doctor_id = p_doctor_id
      AND day_of_week = p_day_of_week
      AND p_start_time < end_time
      AND p_end_time > start_time;

    IF v_overlap_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20022, 'Schedule overlaps with an existing schedule for this doctor on ' || p_day_of_week || '.');
    END IF;

    -- Insert the schedule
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
