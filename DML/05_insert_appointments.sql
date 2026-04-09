-- =============================================
-- DML: APPOINTMENTS (50)
-- Mix of Scheduled, Completed, Cancelled, Rescheduled
-- =============================================

-- Scheduled appointments (20)
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (2, 1, DATE '2026-04-20', TIMESTAMP '2026-04-20 09:00:00', 'Scheduled', 'Routine checkup');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (3, 1, DATE '2026-04-20', TIMESTAMP '2026-04-20 10:00:00', 'Scheduled', 'Chest pain follow-up');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (4, 2, DATE '2026-04-21', TIMESTAMP '2026-04-21 08:00:00', 'Scheduled', 'Heart palpitations');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (5, 3, DATE '2026-04-21', TIMESTAMP '2026-04-21 10:00:00', 'Scheduled', 'Migraine consultation');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (6, 4, DATE '2026-04-21', TIMESTAMP '2026-04-21 08:00:00', 'Scheduled', 'Nerve pain');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (7, 5, DATE '2026-04-22', TIMESTAMP '2026-04-22 09:00:00', 'Scheduled', 'Knee injury');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (8, 6, DATE '2026-04-22', TIMESTAMP '2026-04-22 07:00:00', 'Scheduled', 'Hip replacement consult');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (10, 7, DATE '2026-04-22', TIMESTAMP '2026-04-22 09:00:00', 'Scheduled', 'Child vaccination');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (11, 8, DATE '2026-04-23', TIMESTAMP '2026-04-23 08:00:00', 'Scheduled', 'Pediatric checkup');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (12, 9, DATE '2026-04-23', TIMESTAMP '2026-04-23 08:00:00', 'Scheduled', 'Skin rash');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (13, 10, DATE '2026-04-23', TIMESTAMP '2026-04-23 09:00:00', 'Scheduled', 'Acne treatment');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (14, 11, DATE '2026-04-24', TIMESTAMP '2026-04-24 09:00:00', 'Scheduled', 'Cancer screening');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (15, 12, DATE '2026-04-24', TIMESTAMP '2026-04-24 08:00:00', 'Scheduled', 'Chemotherapy follow-up');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (16, 13, DATE '2026-04-24', TIMESTAMP '2026-04-24 10:00:00', 'Scheduled', 'Anxiety consultation');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (17, 14, DATE '2026-04-25', TIMESTAMP '2026-04-25 08:00:00', 'Scheduled', 'Depression follow-up');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (18, 15, DATE '2026-04-25', TIMESTAMP '2026-04-25 09:00:00', 'Scheduled', 'Pre-surgery consult');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (19, 1, DATE '2026-04-27', TIMESTAMP '2026-04-27 11:00:00', 'Scheduled', 'Blood pressure check');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (20, 3, DATE '2026-04-27', TIMESTAMP '2026-04-27 10:00:00', 'Scheduled', 'Headache evaluation');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (21, 5, DATE '2026-04-28', TIMESTAMP '2026-04-28 09:00:00', 'Scheduled', 'Shoulder pain');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (22, 7, DATE '2026-04-28', TIMESTAMP '2026-04-28 10:00:00', 'Scheduled', 'Child ear infection');

-- Completed appointments (15)
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (23, 1, DATE '2026-03-10', TIMESTAMP '2026-03-10 09:00:00', 'Completed', 'Annual physical');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (24, 2, DATE '2026-03-11', TIMESTAMP '2026-03-11 08:00:00', 'Completed', 'EKG test');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (25, 3, DATE '2026-03-12', TIMESTAMP '2026-03-12 10:00:00', 'Completed', 'Brain MRI review');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (26, 5, DATE '2026-03-13', TIMESTAMP '2026-03-13 09:00:00', 'Completed', 'Cast removal');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (27, 7, DATE '2026-03-14', TIMESTAMP '2026-03-14 09:00:00', 'Completed', 'Growth check');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (28, 9, DATE '2026-03-15', TIMESTAMP '2026-03-15 08:00:00', 'Completed', 'Mole examination');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (29, 11, DATE '2026-03-16', TIMESTAMP '2026-03-16 09:00:00', 'Completed', 'Biopsy results');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (30, 13, DATE '2026-03-17', TIMESTAMP '2026-03-17 10:00:00', 'Completed', 'Therapy session');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (31, 15, DATE '2026-03-18', TIMESTAMP '2026-03-18 09:00:00', 'Completed', 'Post-surgery review');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (32, 2, DATE '2026-03-19', TIMESTAMP '2026-03-19 08:00:00', 'Completed', 'Stress test');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (33, 4, DATE '2026-03-20', TIMESTAMP '2026-03-20 08:00:00', 'Completed', 'Nerve conduction test');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (34, 6, DATE '2026-03-21', TIMESTAMP '2026-03-21 07:00:00', 'Completed', 'X-ray review');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (35, 8, DATE '2026-03-22', TIMESTAMP '2026-03-22 08:00:00', 'Completed', 'Allergy test');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (36, 10, DATE '2026-03-23', TIMESTAMP '2026-03-23 09:00:00', 'Completed', 'Eczema treatment');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (37, 12, DATE '2026-03-24', TIMESTAMP '2026-03-24 08:00:00', 'Completed', 'Blood work review');

-- Cancelled appointments (10)
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (38, 1, DATE '2026-03-25', TIMESTAMP '2026-03-25 09:00:00', 'Cancelled', 'Patient no-show');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (39, 3, DATE '2026-03-26', TIMESTAMP '2026-03-26 10:00:00', 'Cancelled', 'Patient requested cancellation');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (40, 5, DATE '2026-03-27', TIMESTAMP '2026-03-27 09:00:00', 'Cancelled', 'Doctor unavailable');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (41, 7, DATE '2026-03-28', TIMESTAMP '2026-03-28 09:00:00', 'Cancelled', 'Emergency conflict');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (42, 9, DATE '2026-03-29', TIMESTAMP '2026-03-29 08:00:00', 'Cancelled', 'Patient illness');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (43, 11, DATE '2026-03-30', TIMESTAMP '2026-03-30 09:00:00', 'Cancelled', 'Insurance issue');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (44, 13, DATE '2026-03-31', TIMESTAMP '2026-03-31 10:00:00', 'Cancelled', 'Scheduling conflict');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (45, 2, DATE '2026-04-01', TIMESTAMP '2026-04-01 08:00:00', 'Cancelled', 'Patient travel');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (46, 4, DATE '2026-04-02', TIMESTAMP '2026-04-02 08:00:00', 'Cancelled', 'Weather emergency');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (47, 6, DATE '2026-04-03', TIMESTAMP '2026-04-03 07:00:00', 'Cancelled', 'Personal reasons');

-- Rescheduled appointments (5)
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (48, 1, DATE '2026-04-15', TIMESTAMP '2026-04-15 09:00:00', 'Rescheduled', 'Moved from April 10');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (49, 3, DATE '2026-04-16', TIMESTAMP '2026-04-16 10:00:00', 'Rescheduled', 'Moved from April 11');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (50, 5, DATE '2026-04-17', TIMESTAMP '2026-04-17 09:00:00', 'Rescheduled', 'Moved from April 12');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (51, 7, DATE '2026-04-18', TIMESTAMP '2026-04-18 09:00:00', 'Rescheduled', 'Moved from April 13');
INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status, reason) VALUES (52, 9, DATE '2026-04-19', TIMESTAMP '2026-04-19 08:00:00', 'Rescheduled', 'Moved from April 14');

COMMIT;