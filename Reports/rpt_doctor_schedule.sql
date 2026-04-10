-- =============================================
-- REPORT: Doctor Schedule
-- Shows full weekly schedule for each doctor
-- =============================================

SELECT 
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    dep.dept_name AS department,
    ds.day_of_week,
    TO_CHAR(ds.start_time, 'HH24:MI') AS start_time,
    TO_CHAR(ds.end_time, 'HH24:MI') AS end_time,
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
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;