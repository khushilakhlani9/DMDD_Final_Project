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
    -- Get day name from the date
    v_day_name := TRIM(TO_CHAR(p_date, 'Day'));

    -- Check if doctor is on vacation
    SELECT COUNT(*) INTO v_vacation_count
    FROM doctor_vacation
    WHERE doctor_id = p_doctor_id
      AND p_date BETWEEN start_date AND end_date;

    IF v_vacation_count > 0 THEN
        RETURN 'NOT AVAILABLE - Doctor is on vacation.';
    END IF;

    -- Check if doctor works on this day and time
    SELECT COUNT(*) INTO v_schedule_count
    FROM doctor_schedule
    WHERE doctor_id = p_doctor_id
      AND day_of_week = v_day_name
      AND p_time >= start_time
      AND p_time < end_time;

    IF v_schedule_count = 0 THEN
        RETURN 'NOT AVAILABLE - Doctor does not work at this day/time.';
    END IF;

    -- Check if doctor already has 5 appointments that day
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