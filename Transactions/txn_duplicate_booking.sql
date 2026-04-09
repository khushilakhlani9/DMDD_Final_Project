-- =============================================
-- TRANSACTION TEST: Duplicate Booking Prevention
-- Expected: First booking succeeds, second fails
-- =============================================

-- First, we need some test data. Insert a department, specialization, doctor, and patient

INSERT INTO specialization (spec_name) VALUES ('Cardiology');
INSERT INTO department (dept_name, location, phone) VALUES ('Heart Center', 'Building A', '555-0101');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email)
VALUES ('John', 'Smith', 1, 1, '555-1111', 'john.smith@hospital.com');
INSERT INTO patient (first_name, last_name, dob, gender, phone)
VALUES ('Alice', 'Johnson', DATE '1990-05-15', 'Female', '555-2222');
COMMIT;

-- =============================================
-- TEST CASE: Book the same appointment twice
-- =============================================

-- Step 1: First booking (should succeed)
BEGIN
    INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason)
    VALUES (1, 1, DATE '2026-04-20', TIMESTAMP '2026-04-20 10:00:00', 'Scheduled', 'Routine checkup');
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('SUCCESS: First appointment booked.');
END;
/

-- Step 2: Duplicate booking — same doctor, same date, same time (should fail)
DECLARE
    v_count NUMBER;
BEGIN
    -- Check for duplicate
    SELECT COUNT(*) INTO v_count
    FROM appointment
    WHERE doctor_id = 1
      AND appointment_date = DATE '2026-04-20'
      AND appointment_time = TIMESTAMP '2026-04-20 10:00:00'
      AND status = 'Scheduled';

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20050, 'DUPLICATE BOOKING DETECTED: This doctor already has an appointment at this date and time.');
    END IF;

    INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason)
    VALUES (1, 1, DATE '2026-04-20', TIMESTAMP '2026-04-20 10:00:00', 'Scheduled', 'Another checkup');
    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('TRANSACTION FAILED: ' || SQLERRM);
END;
/