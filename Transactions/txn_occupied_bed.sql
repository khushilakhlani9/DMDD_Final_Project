-- =============================================
-- TRANSACTION TEST: Occupied Bed Assignment Failure
-- Expected: First admission succeeds, second fails
-- =============================================

-- Insert test data (skip if already exists)
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('R101', 'General', 1, 'Y');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 1, 'Available');
COMMIT;

-- =============================================
-- TEST CASE: Assign the same bed to two patients
-- =============================================

-- Step 1: First admission — assign bed to patient (should succeed)
DECLARE
    v_bed_status VARCHAR2(20);
BEGIN
    -- Check bed is available
    SELECT bed_status INTO v_bed_status FROM bed WHERE bed_id = 1;

    IF v_bed_status != 'Available' THEN
        RAISE_APPLICATION_ERROR(-20060, 'Bed is not available.');
    END IF;

    -- Admit patient and mark bed as occupied
    INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status)
    VALUES (1, 1, 1, SYSDATE, 'Chest Pain', 'Active');

    UPDATE bed SET bed_status = 'Occupied' WHERE bed_id = 1;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('SUCCESS: Patient admitted and bed assigned.');
END;
/

-- Step 2: Try to assign the SAME bed to another patient (should fail)
-- First insert another patient for testing
INSERT INTO patient (first_name, last_name, dob, gender, phone)
VALUES ('Bob', 'Williams', DATE '1985-08-20', 'Male', '555-3333');
COMMIT;

DECLARE
    v_bed_status VARCHAR2(20);
BEGIN
    -- Check bed status
    SELECT bed_status INTO v_bed_status FROM bed WHERE bed_id = 1;

    IF v_bed_status != 'Available' THEN
        RAISE_APPLICATION_ERROR(-20061, 'BED OCCUPIED: This bed is already assigned to an active admission. Cannot assign.');
    END IF;

    INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status)
    VALUES (2, 1, 1, SYSDATE, 'Fever', 'Active');

    UPDATE bed SET bed_status = 'Occupied' WHERE bed_id = 1;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('TRANSACTION FAILED: ' || SQLERRM);
END;
/