CREATE OR REPLACE TRIGGER trg_schedule_overlap
BEFORE INSERT OR UPDATE ON doctor_schedule
FOR EACH ROW
DECLARE
    v_overlap_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_overlap_count
    FROM doctor_schedule
    WHERE doctor_id = :NEW.doctor_id
      AND day_of_week = :NEW.day_of_week
      AND schedule_id != NVL(:NEW.schedule_id, -1)
      AND :NEW.start_time < end_time
      AND :NEW.end_time > start_time;

    IF v_overlap_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20040, 'Schedule overlaps with an existing schedule for this doctor.');
    END IF;
END;
/


DROP TRIGGER trg_schedule_overlap;

