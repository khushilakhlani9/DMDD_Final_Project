-- =============================================
-- TRANSACTION TEST: Booking During Doctor Vacation
-- Doctor 1 (James Wilson) is on vacation May 1-7
-- Expected: Booking during vacation fails
-- =============================================

-- Step 1: Verify the vacation exists
SELECT doctor_id, start_date, end_date, reason 
FROM doctor_vacation 
WHERE doctor_id = 1;

-- Step 2: Try to book appointment during vacation (should fail)
BEGIN
    sp_book_appointment(
        p_patient_id => 2,
        p_doctor_id  => 1,
        p_date       => DATE '2026-05-03',
        p_time       => TIMESTAMP '2026-05-03 10:00:00',
        p_reason     => 'Routine checkup'
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TRANSACTION FAILED: ' || SQLERRM);
END;
/

-- Step 3: Book appointment outside vacation (should succeed)
BEGIN
    sp_book_appointment(
        p_patient_id => 2,
        p_doctor_id  => 1,
        p_date       => DATE '2026-05-11',
        p_time       => TIMESTAMP '2026-05-11 10:00:00',
        p_reason     => 'Routine checkup'
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TRANSACTION FAILED: ' || SQLERRM);
END;
/