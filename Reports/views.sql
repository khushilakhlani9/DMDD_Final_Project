-- =============================================
-- VIEW 1: Daily Appointments View
-- =============================================
CREATE OR REPLACE VIEW vw_daily_appointments AS
SELECT 
    a.appointment_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    d.first_name || ' ' || d.last_name AS doctor_name,
    s.spec_name AS specialization,
    dep.dept_name AS department,
    a.appointment_date,
    TO_CHAR(a.appointment_time, 'HH24:MI') AS appointment_time,
    a.status,
    a.reason
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id
JOIN specialization s ON d.spec_id = s.spec_id
JOIN department dep ON d.dept_id = dep.dept_id;

-- =============================================
-- VIEW 2: Doctor Schedule View
-- =============================================
CREATE OR REPLACE VIEW vw_doctor_schedule AS
SELECT 
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    dep.dept_name AS department,
    s.spec_name AS specialization,
    ds.day_of_week,
    TO_CHAR(ds.start_time, 'HH24:MI') AS start_time,
    TO_CHAR(ds.end_time, 'HH24:MI') AS end_time
FROM doctor d
JOIN department dep ON d.dept_id = dep.dept_id
JOIN specialization s ON d.spec_id = s.spec_id
JOIN doctor_schedule ds ON d.doctor_id = ds.doctor_id;

-- =============================================
-- VIEW 3: Bed Occupancy View
-- =============================================
CREATE OR REPLACE VIEW vw_bed_occupancy AS
SELECT 
    r.room_number,
    r.room_type,
    r.floor,
    COUNT(b.bed_id) AS total_beds,
    SUM(CASE WHEN b.bed_status = 'Occupied' THEN 1 ELSE 0 END) AS occupied_beds,
    SUM(CASE WHEN b.bed_status = 'Available' THEN 1 ELSE 0 END) AS available_beds,
    ROUND(SUM(CASE WHEN b.bed_status = 'Occupied' THEN 1 ELSE 0 END) / COUNT(b.bed_id) * 100, 1) AS occupancy_pct
FROM room r
JOIN bed b ON r.room_id = b.room_id
WHERE r.is_active = 'Y'
GROUP BY r.room_number, r.room_type, r.floor;

-- =============================================
-- VIEW 4: Revenue Summary View
-- =============================================
CREATE OR REPLACE VIEW vw_revenue_summary AS
SELECT 
    TO_CHAR(b.bill_date, 'YYYY-MM') AS bill_month,
    COUNT(b.bill_id) AS total_bills,
    SUM(b.total_amount) AS total_billed,
    SUM(b.insurance_discount) AS total_discounts,
    SUM(b.net_amount) AS total_net,
    SUM(CASE WHEN b.bill_status = 'Paid' THEN 1 ELSE 0 END) AS paid_count,
    SUM(CASE WHEN b.bill_status = 'Pending' THEN 1 ELSE 0 END) AS pending_count
FROM billing b
GROUP BY TO_CHAR(b.bill_date, 'YYYY-MM');

-- =============================================
-- VIEW 5: Doctor Availability View
-- =============================================
CREATE OR REPLACE VIEW vw_doctor_availability AS
SELECT 
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    dep.dept_name AS department,
    d.is_active,
    CASE 
        WHEN dv.vacation_id IS NOT NULL THEN 'On Vacation until ' || TO_CHAR(dv.end_date, 'YYYY-MM-DD')
        ELSE 'Active'
    END AS current_status,
    (SELECT COUNT(*) FROM appointment a 
     WHERE a.doctor_id = d.doctor_id 
       AND a.appointment_date = TRUNC(SYSDATE) 
       AND a.status = 'Scheduled') AS todays_appointments
FROM doctor d
JOIN department dep ON d.dept_id = dep.dept_id
LEFT JOIN doctor_vacation dv ON d.doctor_id = dv.doctor_id 
    AND TRUNC(SYSDATE) BETWEEN dv.start_date AND dv.end_date;