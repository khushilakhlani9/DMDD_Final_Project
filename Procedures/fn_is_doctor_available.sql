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
    v_time_only       TIMESTAMP;
BEGIN
    v_day_name := TRIM(TO_CHAR(p_date, 'Day'));
    
    -- Extract only the time portion, set date to 2026-01-01 to match schedule
    v_time_only := TIMESTAMP '2026-01-01 00:00:00' + (p_time - TRUNC(p_time));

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
      AND v_time_only >= start_time
      AND v_time_only < end_time;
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
