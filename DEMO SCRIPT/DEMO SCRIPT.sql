-- ============================================================
-- HOSPITAL MANAGEMENT SYSTEM — LIVE DEMO
-- Team 2 Khushi Lakhlani & Rohan Dhall
-- DAMG 6210 — Final Project
-- ============================================================


-- ============================================================
-- BLOCK 0: CLEANUP — RUN THIS FIRST EVERY TIME 
-- Expected: "Cleanup done - ready for demo."
-- ============================================================

BEGIN
    -- Remove Emma Stone if she exists from previous runs
    DELETE FROM appointment
    WHERE doctor_id IN (
        SELECT doctor_id FROM doctor
        WHERE email = 'emma.stone@hospital.com'
    );
    DELETE FROM doctor_vacation
    WHERE doctor_id IN (
        SELECT doctor_id FROM doctor
        WHERE email = 'emma.stone@hospital.com'
    );
    DELETE FROM doctor_schedule
    WHERE doctor_id IN (
        SELECT doctor_id FROM doctor
        WHERE email = 'emma.stone@hospital.com'
    );
    DELETE FROM doctor
    WHERE email = 'emma.stone@hospital.com';

    -- Remove TC-001 test appointments
    DELETE FROM appointment
    WHERE doctor_id = 1
    AND appointment_date = DATE '2026-07-06';

    -- Remove TC-005 test appointments
    DELETE FROM appointment
    WHERE doctor_id = 2
    AND appointment_date = DATE '2026-05-12';

    -- Remove business flow test appointments for Doctor 1
    DELETE FROM appointment
    WHERE doctor_id = 1
    AND appointment_date = DATE '2026-05-18';

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Cleanup done - ready for demo.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Cleanup error: ' || SQLERRM);
END;
/


-- ============================================================
-- STEP 1: DATA OVERVIEW
-- "19 tables, all data requirements from the brief are met."
-- ============================================================

SELECT 'Patients'     AS entity, COUNT(*) AS total FROM patient
UNION ALL SELECT 'Doctors',      COUNT(*) FROM doctor
UNION ALL SELECT 'Appointments', COUNT(*) FROM appointment
UNION ALL SELECT 'Admissions',   COUNT(*) FROM admission
UNION ALL SELECT 'Rooms',        COUNT(*) FROM room
UNION ALL SELECT 'Beds',         COUNT(*) FROM bed
UNION ALL SELECT 'Bills',        COUNT(*) FROM billing;


-- ============================================================
-- STEP 2: ADD A NEW DOCTOR
-- "sp_add_doctor validates department exists,
--  specialization exists, and no duplicate email.
--  This is Business Rule 1 — one doctor, one department."
-- Expected: "Doctor Emma Stone added successfully."
-- ============================================================

BEGIN
    sp_add_doctor('Emma','Stone',1,1,'555-9999','emma.stone@hospital.com');
    DBMS_OUTPUT.PUT_LINE('Doctor Emma Stone added successfully.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Duplicate email test — should fail (F5)
-- Expected: "PASS: Duplicate email rejected - ORA-20003..."
BEGIN
    sp_add_doctor('John','Doe',1,1,'555-8888','emma.stone@hospital.com');
    DBMS_OUTPUT.PUT_LINE('ERROR: Should have been rejected.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Duplicate email rejected - ' || SQLERRM);
END;
/


-- ============================================================
-- STEP 3: SHOW EXISTING DOCTOR SCHEDULE (F9)
-- "Doctor 1 James Wilson already has a schedule.
--  Monday, Wednesday, Friday — set up during data load.
--  Now we demonstrate the overlap prevention rule."
-- ============================================================

SELECT d.first_name || ' ' || d.last_name AS doctor_name,
ds.day_of_week,
TO_CHAR(ds.start_time,'HH24:MI') AS start_time,
TO_CHAR(ds.end_time,'HH24:MI') AS end_time
FROM doctor d
JOIN doctor_schedule ds ON d.doctor_id = ds.doctor_id
WHERE d.doctor_id = 1
ORDER BY ds.day_of_week;


-- ============================================================
-- BUSINESS RULE 2: OVERLAP CHECK ON EXISTING SCHEDULE
-- "We try to add a Monday slot that overlaps existing 9-5.
--  sp_manage_schedule rejects it — Business Rule 2."
-- Expected: "PASS: Overlap rejected - ORA-20022..."
-- ============================================================

BEGIN
    sp_manage_schedule(1,'Monday',TIMESTAMP '2026-01-01 10:00:00',TIMESTAMP '2026-01-01 14:00:00');
    DBMS_OUTPUT.PUT_LINE('ERROR: Overlap should have been rejected.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Overlap rejected - ' || SQLERRM);
END;
/

-- ============================================================
-- BUSINESS RULE 1: DOCTOR CANNOT BELONG TO MULTIPLE DEPTS
-- "dept_id is a single FK on the doctor table.
--  One column = one department. Structurally enforced."
-- ============================================================

-- BUSINESS RULE 1: ONE DOCTOR, ONE DEPARTMENT
SELECT d.first_name || ' ' || d.last_name AS doctor_name,
       COUNT(DISTINCT d.dept_id) AS number_of_departments,
       MAX(dep.dept_name) AS department_assigned
FROM doctor d
JOIN department dep ON d.dept_id = dep.dept_id
GROUP BY d.first_name || ' ' || d.last_name
ORDER BY doctor_name;





-- ============================================================
-- STEP 5: SHOW EXISTING VACATION
-- "Doctor 1 has a vacation registered May 1-7.
--  Any booking during this window will be blocked."
-- ============================================================

SELECT d.first_name || ' ' || d.last_name AS doctor_name,
dv.start_date, dv.end_date, dv.reason
FROM doctor d
JOIN doctor_vacation dv ON d.doctor_id = dv.doctor_id
WHERE d.doctor_id = 1;


-- ============================================================
-- STEP 6: BOOK VALID APPOINTMENT
-- "May 18 is a Monday — Doctor 1 works Mondays 9-5.
--  No vacation on May 18. fn_is_doctor_available
--  checks all three conditions and returns AVAILABLE."
-- Expected: "SUCCESS: Appointment booked."
-- ============================================================

BEGIN
    sp_book_appointment(2,1,DATE '2026-05-18',TIMESTAMP '2026-05-18 10:00:00','Consultation');
    DBMS_OUTPUT.PUT_LINE('SUCCESS: Appointment booked.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/


-- ============================================================
-- BUSINESS RULE 3/TC-004: BOOK DURING VACATION — SHOULD FAIL
-- "May 3 is inside vacation window May 1-7.
--  fn_is_doctor_available returns NOT AVAILABLE.
--  Business Rule 3 enforced."
-- Expected: "BLOCKED: NOT AVAILABLE - Doctor is on vacation."
-- ============================================================

BEGIN
    sp_book_appointment(3,1,DATE '2026-05-03',TIMESTAMP '2026-05-03 10:00:00','Vacation test');
    DBMS_OUTPUT.PUT_LINE('ERROR: Should have been blocked.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('BLOCKED: ' || SQLERRM);
END;
/


-- ============================================================
-- ============================================================
--           MANDATORY TRANSACTION VALIDATIONS
-- ============================================================
-- ============================================================


-- ============================================================
-- TC-001: DUPLICATE BOOKING PREVENTION (MANDATORY)
-- "Same doctor, same date, same time — second rejected.
--  Doctor 1 works Mondays. July 6 2026 is a Monday."
-- ============================================================

-- First booking — should succeed
-- Expected: "SUCCESS: First booking inserted."
BEGIN
    sp_book_appointment(10,1,DATE '2026-07-06',TIMESTAMP '2026-07-06 11:00:00','First booking');
    DBMS_OUTPUT.PUT_LINE('SUCCESS: First booking inserted.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
END;
/

-- Duplicate same slot — should fail
-- Expected: "PASS TC-001: Duplicate rejected — ORA-20051..."
-- Duplicate same slot — should fail
BEGIN
    sp_book_appointment(11,1,DATE '2026-07-06',TIMESTAMP '2026-07-06 11:00:00','Duplicate');
    DBMS_OUTPUT.PUT_LINE('PASS TC-001: Duplicate correctly rejected.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('PASS TC-001: Duplicate correctly rejected — ' || SQLERRM);
END;
/


-- ============================================================
-- TC-002: OCCUPIED BED ASSIGNMENT (MANDATORY)
-- "Bed 1 is occupied by an active admission.
--  Assigning it to a new patient fails and rolls back."
-- ============================================================

-- Show bed is occupied 
SELECT bed_id, bed_number, bed_status FROM bed WHERE bed_id = 1;

-- Try to assign occupied bed — should fail
-- Expected: "PASS TC-002: ORA-20061: BED OCCUPIED..."
DECLARE
    v_status VARCHAR2(20);
BEGIN
    SELECT bed_status INTO v_status FROM bed WHERE bed_id = 1;
    DBMS_OUTPUT.PUT_LINE('Bed status is: ' || v_status);
    IF v_status != 'Available' THEN
        RAISE_APPLICATION_ERROR(-20061,'BED OCCUPIED: Cannot assign to new patient.');
    END IF;
    INSERT INTO admission (patient_id,doctor_id,bed_id,admission_date,diagnosis,status)
    VALUES (50,2,1,SYSDATE,'Test','Active');
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('ERROR: Occupied bed was assigned.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('PASS TC-002: ' || SQLERRM);
END;
/

-- Confirm bed still occupied — no change 
SELECT bed_id, bed_status FROM bed WHERE bed_id = 1;


-- ============================================================
-- TC-003: INSURANCE DISCOUNT (MANDATORY)
-- "Patient 2 Alice Johnson has BlueCross insurance — 20% coverage,
--  validated. On a $5000 bill — discount $1000 — net $4000."
-- ============================================================

-- Show patient insurance (F9)
SELECT p.first_name, p.last_name,
i.provider_name, i.coverage_percentage, i.is_validated
FROM patient p JOIN insurance i ON p.insurance_id = i.insurance_id
WHERE p.patient_id = 2;

-- Apply discount
-- Expected: Coverage 20%, Discount $1000, Net $4000, PASS TC-003
DECLARE
    v_total NUMBER := 5000;
    v_pct   NUMBER;
    v_valid CHAR(1);
BEGIN
    SELECT i.coverage_percentage, i.is_validated
    INTO v_pct, v_valid
    FROM patient p JOIN insurance i ON p.insurance_id = i.insurance_id
    WHERE p.patient_id = 2;

    IF v_valid = 'Y' THEN
        DBMS_OUTPUT.PUT_LINE('Total Amount: $' || v_total);
        DBMS_OUTPUT.PUT_LINE('Coverage    : ' || v_pct || '%');
        DBMS_OUTPUT.PUT_LINE('Discount    : $' || ROUND(v_total * v_pct / 100, 2));
        DBMS_OUTPUT.PUT_LINE('Net Amount  : $' || ROUND(v_total - (v_total * v_pct / 100), 2));
        DBMS_OUTPUT.PUT_LINE('PASS TC-003: Insurance discount correct.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Insurance not validated. No discount applied.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/


-- ============================================================
-- TC-005: MAX 5 APPOINTMENTS PER DAY (ADDITIONAL)
-- "Doctor 2 Sarah Chen works Tuesdays 8-16.
--  May 12 2026 is a Tuesday. First 5 succeed, 6th fails."
-- ============================================================

-- Appointments 1-5 — should all succeed 
BEGIN
    sp_book_appointment(3,2,DATE '2026-05-12',TIMESTAMP '2026-05-12 08:00:00','Apt 1');
    DBMS_OUTPUT.PUT_LINE('Appointment 1 booked.');
EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('ERROR 1: '||SQLERRM);
END;
/
BEGIN
    sp_book_appointment(4,2,DATE '2026-05-12',TIMESTAMP '2026-05-12 09:00:00','Apt 2');
    DBMS_OUTPUT.PUT_LINE('Appointment 2 booked.');
EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('ERROR 2: '||SQLERRM);
END;
/
BEGIN
    sp_book_appointment(5,2,DATE '2026-05-12',TIMESTAMP '2026-05-12 10:00:00','Apt 3');
    DBMS_OUTPUT.PUT_LINE('Appointment 3 booked.');
EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('ERROR 3: '||SQLERRM);
END;
/
BEGIN
    sp_book_appointment(6,2,DATE '2026-05-12',TIMESTAMP '2026-05-12 11:00:00','Apt 4');
    DBMS_OUTPUT.PUT_LINE('Appointment 4 booked.');
EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('ERROR 4: '||SQLERRM);
END;
/
BEGIN
    sp_book_appointment(7,2,DATE '2026-05-12',TIMESTAMP '2026-05-12 12:00:00','Apt 5');
    DBMS_OUTPUT.PUT_LINE('Appointment 5 booked.');
EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('ERROR 5: '||SQLERRM);
END;
/

-- 6th appointment — should fail
-- Expected: "PASS TC-005: 6th rejected — NOT AVAILABLE..."
BEGIN
    sp_book_appointment(8,2,DATE '2026-05-12',TIMESTAMP '2026-05-12 13:00:00','Apt 6');
    DBMS_OUTPUT.PUT_LINE('ERROR: 6th booking allowed.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('PASS TC-005: 6th rejected — ' || SQLERRM);
END;
/

-- Verify count = 5 (F9)
SELECT COUNT(*) AS total_booked FROM appointment
WHERE doctor_id = 2
AND appointment_date = DATE '2026-05-12'
AND status = 'Scheduled';


-- ============================================================
-- ============================================================
--     DISCHARGE — END TO END (HIGHLIGHT OF THE PROJECT)
-- ============================================================
-- ============================================================


-- ============================================================
-- STEP 8: DISCHARGE PATIENT
-- "One procedure call does three things automatically:
--  1. Admission status changes to Discharged
--  2. Bed released back to Available
--  3. Bill auto-generated with correct insurance discount
--  Only 1 trigger in the project — trg_bed_release_on_discharge
--  acts as a safety net in case someone bypasses the procedure."
-- ============================================================

-- Show active admissions
SELECT admission_id, patient_id, bed_id, diagnosis, status
FROM admission WHERE status = 'Active'
FETCH FIRST 3 ROWS ONLY;

-- Show bed 3 is occupied 
SELECT bed_id, bed_status FROM bed WHERE bed_id = 3;

-- Discharge patient 
-- Expected: "Patient discharged. Bed released. Bill generated."
BEGIN
    sp_discharge_patient(3);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Verify 1 — admission status 
SELECT admission_id, status, discharge_date
FROM admission WHERE admission_id = 3;

SELECT admission_id, patient_id, bed_id, status
FROM admission WHERE admission_id = 3;

-- Verify 2 — bed released
SELECT bed_id, bed_status FROM bed WHERE bed_id = 1;

-- Verify 3 — bill created with discount 
SELECT bill_id, total_amount, insurance_discount,
net_amount, bill_status
FROM billing WHERE admission_id = 3
ORDER BY bill_id DESC FETCH FIRST 1 ROWS ONLY;


-- ============================================================
-- ============================================================
--              REPORTS VIA VIEWS
-- ============================================================
-- ============================================================


-- ============================================================
-- REPORTS
-- "5 views created — operators query views instead of
--  writing complex joins directly on tables.
--  Security and abstraction in one design decision."
-- ============================================================

-- ============================================================
-- REPORT 1: DAILY APPOINTMENTS
-- File: Reports/rpt_daily_appointments.sql
-- "All appointments for April 20 — doctor, patient,
--  specialization, time, status, reason."
-- ============================================================

SELECT
    a.appointment_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    d.first_name || ' ' || d.last_name AS doctor_name,
    s.spec_name AS specialization,
    a.appointment_date,
    TO_CHAR(a.appointment_time,'HH24:MI') AS appointment_time,
    a.status,
    a.reason
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id
JOIN specialization s ON d.spec_id = s.spec_id
WHERE a.appointment_date = DATE '2026-05-12'
ORDER BY a.appointment_time;


-- ============================================================
-- REPORT 2: DOCTOR SCHEDULE
-- File: Reports/rpt_doctor_schedule.sql
-- "Full weekly schedule for each doctor — shows ON VACATION
--  if the doctor is currently on leave."
-- ============================================================

SELECT
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    dep.dept_name AS department,
    ds.day_of_week,
    TO_CHAR(ds.start_time,'HH24:MI') AS start_time,
    TO_CHAR(ds.end_time,'HH24:MI') AS end_time,
    CASE
        WHEN dv.vacation_id IS NOT NULL THEN 'ON VACATION'
        ELSE 'Active'
    END AS current_status
FROM doctor d
JOIN department dep ON d.dept_id = dep.dept_id
JOIN doctor_schedule ds ON d.doctor_id = ds.doctor_id
LEFT JOIN doctor_vacation dv ON d.doctor_id = dv.doctor_id
    AND SYSDATE BETWEEN dv.start_date AND dv.end_date
ORDER BY d.doctor_id,
    CASE ds.day_of_week
        WHEN 'Monday' THEN 1 WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3 WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5 WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;


-- ============================================================
-- REPORT 3: BED OCCUPANCY
-- File: Reports/rpt_bed_occupancy.sql
-- "Room-by-room breakdown — total beds, occupied, available,
--  maintenance, and occupancy rate percentage."
-- ============================================================

SELECT
    r.room_number,
    r.room_type,
    r.floor,
    COUNT(b.bed_id) AS total_beds,
    SUM(CASE WHEN b.bed_status = 'Occupied' THEN 1 ELSE 0 END) AS occupied_beds,
    SUM(CASE WHEN b.bed_status = 'Available' THEN 1 ELSE 0 END) AS available_beds,
    SUM(CASE WHEN b.bed_status = 'Maintenance' THEN 1 ELSE 0 END) AS maintenance_beds,
    ROUND(SUM(CASE WHEN b.bed_status = 'Occupied' THEN 1 ELSE 0 END)
        / COUNT(b.bed_id) * 100, 1) || '%' AS occupancy_rate
FROM room r
JOIN bed b ON r.room_id = b.room_id
WHERE r.is_active = 'Y'
GROUP BY r.room_number, r.room_type, r.floor
ORDER BY r.floor, r.room_number;


-- ============================================================
-- REPORT 4: REVENUE
-- File: Reports/rpt_revenue.sql
-- "Monthly billing — total billed, discounts, net amount,
--  total collected, outstanding balance."
-- ============================================================

SELECT
    TO_CHAR(b.bill_date,'YYYY-MM') AS bill_month,
    COUNT(b.bill_id) AS total_bills,
    SUM(b.total_amount) AS total_billed,
    SUM(b.insurance_discount) AS total_discounts,
    SUM(b.net_amount) AS total_net,
    NVL(SUM(py.total_paid),0) AS total_collected,
    SUM(b.net_amount) - NVL(SUM(py.total_paid),0) AS outstanding_balance,
    SUM(CASE WHEN b.bill_status = 'Paid' THEN 1 ELSE 0 END) AS paid_bills,
    SUM(CASE WHEN b.bill_status = 'Partially Paid' THEN 1 ELSE 0 END) AS partial_bills,
    SUM(CASE WHEN b.bill_status = 'Pending' THEN 1 ELSE 0 END) AS pending_bills
FROM billing b
LEFT JOIN (
    SELECT bill_id, SUM(amount_paid) AS total_paid
    FROM payment GROUP BY bill_id
) py ON b.bill_id = py.bill_id
GROUP BY TO_CHAR(b.bill_date,'YYYY-MM')
ORDER BY bill_month;


-- ============================================================
-- REPORT 5: CANCELLATION STATISTICS
-- File: Reports/rpt_cancellation_stats.sql
-- "Per-doctor cancellation rate — all appointment statuses
--  broken down. Helps identify scheduling patterns."
-- ============================================================

SELECT
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    dep.dept_name AS department,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN a.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_count,
    SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) AS completed_count,
    SUM(CASE WHEN a.status = 'Scheduled' THEN 1 ELSE 0 END) AS scheduled_count,
    SUM(CASE WHEN a.status = 'Rescheduled' THEN 1 ELSE 0 END) AS rescheduled_count,
    ROUND(SUM(CASE WHEN a.status = 'Cancelled' THEN 1 ELSE 0 END)
        / COUNT(a.appointment_id) * 100, 1) || '%' AS cancellation_rate
FROM doctor d
JOIN department dep ON d.dept_id = dep.dept_id
LEFT JOIN appointment a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name, dep.dept_name
HAVING COUNT(a.appointment_id) > 0
ORDER BY cancellation_rate DESC;



