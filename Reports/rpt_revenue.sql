-- =============================================
-- REPORT: Cancellation Statistics
-- Cancellation counts and rates by doctor/month
-- =============================================

SELECT 
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    dep.dept_name AS department,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN a.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_count,
    SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) AS completed_count,
    SUM(CASE WHEN a.status = 'Scheduled' THEN 1 ELSE 0 END) AS scheduled_count,
    SUM(CASE WHEN a.status = 'Rescheduled' THEN 1 ELSE 0 END) AS rescheduled_count,
    ROUND(SUM(CASE WHEN a.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(a.appointment_id) * 100, 1) || '%' AS cancellation_rate
FROM doctor d
JOIN department dep ON d.dept_id = dep.dept_id
LEFT JOIN appointment a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name, dep.dept_name
HAVING COUNT(a.appointment_id) > 0
ORDER BY cancellation_rate DESC;




