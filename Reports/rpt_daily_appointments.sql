-- =============================================
-- REPORT: Daily Appointments
-- Shows all appointments for a given date
-- =============================================

SELECT 
    a.appointment_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    d.first_name || ' ' || d.last_name AS doctor_name,
    s.spec_name AS specialization,
    a.appointment_date,
    TO_CHAR(a.appointment_time, 'HH24:MI') AS appointment_time,
    a.status,
    a.reason
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id
JOIN specialization s ON d.spec_id = s.spec_id
WHERE a.appointment_date = DATE '2026-04-20'
ORDER BY a.appointment_time;