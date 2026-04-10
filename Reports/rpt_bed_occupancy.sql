-- =============================================
-- REPORT: Bed Occupancy
-- Room-wise bed availability and occupancy rate
-- =============================================

SELECT 
    r.room_number,
    r.room_type,
    r.floor,
    COUNT(b.bed_id) AS total_beds,
    SUM(CASE WHEN b.bed_status = 'Occupied' THEN 1 ELSE 0 END) AS occupied_beds,
    SUM(CASE WHEN b.bed_status = 'Available' THEN 1 ELSE 0 END) AS available_beds,
    SUM(CASE WHEN b.bed_status = 'Maintenance' THEN 1 ELSE 0 END) AS maintenance_beds,
    ROUND(SUM(CASE WHEN b.bed_status = 'Occupied' THEN 1 ELSE 0 END) / COUNT(b.bed_id) * 100, 1) || '%' AS occupancy_rate
FROM room r
JOIN bed b ON r.room_id = b.room_id
WHERE r.is_active = 'Y'
GROUP BY r.room_number, r.room_type, r.floor
ORDER BY r.floor, r.room_number;