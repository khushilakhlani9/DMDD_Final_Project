-- =============================================
-- TRANSACTION TEST: Max 5 Appointments Per Doctor Per Day
-- Book 5 appointments for Doctor 2 on same day, 6th must fail
-- Expected: First 5 succeed, 6th fails
-- =============================================

-- Step 1: Book 5 appointments (should all succeed)
BEGIN
    sp_book_appointment(3, 2, DATE '2026-05-12', TIMESTAMP '2026-05-12 08:00:00', 'Checkup 1');
    DBMS_OUTPUT.PUT_LINE('Appointment 1 booked.');
END;
/

BEGIN
    sp_book_appointment(4, 2, DATE '2026-05-12', TIMESTAMP '2026-05-12 09:00:00', 'Checkup 2');
    DBMS_OUTPUT.PUT_LINE('Appointment 2 booked.');
END;
/

BEGIN
    sp_book_appointment(5, 2, DATE '2026-05-12', TIMESTAMP '2026-05-12 10:00:00', 'Checkup 3');
    DBMS_OUTPUT.PUT_LINE('Appointment 3 booked.');
END;
/

BEGIN
    sp_book_appointment(6, 2, DATE '2026-05-12', TIMESTAMP '2026-05-12 11:00:00', 'Checkup 4');
    DBMS_OUTPUT.PUT_LINE('Appointment 4 booked.');
END;
/

BEGIN
    sp_book_appointment(7, 2, DATE '2026-05-12', TIMESTAMP '2026-05-12 12:00:00', 'Checkup 5');
    DBMS_OUTPUT.PUT_LINE('Appointment 5 booked.');
END;
/

-- Step 2: 6th appointment same day (should fail)
BEGIN
    sp_book_appointment(8, 2, DATE '2026-05-12', TIMESTAMP '2026-05-12 13:00:00', 'Checkup 6');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TRANSACTION FAILED: ' || SQLERRM);
END;
/

-- Step 3: Verify only 5 appointments exist for that day
SELECT COUNT(*) AS appointment_count 
FROM appointment 
WHERE doctor_id = 2 
  AND appointment_date = DATE '2026-05-12'
  AND status = 'Scheduled';
  
  
  
  SELECT COUNT(*) FROM appointment 
WHERE doctor_id = 2 
  AND appointment_date = DATE '2026-05-12'
  AND status = 'Scheduled';
  
  
  SELECT appointment_id, doctor_id, appointment_date, status 
FROM appointment 
WHERE doctor_id = 2 
ORDER BY appointment_id DESC
FETCH FIRST 10 ROWS ONLY;

SELECT fn_is_doctor_available(2, DATE '2026-05-12', TIMESTAMP '2026-05-12 08:00:00') FROM dual;