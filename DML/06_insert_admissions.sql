-- =============================================
-- DML: ADMISSIONS (10)
-- Mix of Active and Discharged
-- =============================================

-- Active admissions (6)
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status) VALUES (2, 1, 1, DATE '2026-04-05', 'Chest pain observation', 'Active');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status) VALUES (5, 3, 3, DATE '2026-04-06', 'Severe migraine', 'Active');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status) VALUES (8, 5, 5, DATE '2026-04-07', 'Fractured leg', 'Active');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status) VALUES (11, 7, 7, DATE '2026-04-08', 'Pediatric pneumonia', 'Active');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status) VALUES (15, 11, 9, DATE '2026-04-09', 'Tumor removal recovery', 'Active');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, diagnosis, status) VALUES (18, 15, 11, DATE '2026-04-09', 'Post-surgery monitoring', 'Active');

-- Discharged admissions (4)
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, discharge_date, diagnosis, status) VALUES (20, 1, 13, DATE '2026-03-20', DATE '2026-03-25', 'Heart arrhythmia', 'Discharged');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, discharge_date, diagnosis, status) VALUES (23, 3, 15, DATE '2026-03-15', DATE '2026-03-22', 'Brain scan observation', 'Discharged');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, discharge_date, diagnosis, status) VALUES (26, 5, 17, DATE '2026-03-10', DATE '2026-03-18', 'Hip surgery recovery', 'Discharged');
INSERT INTO admission (patient_id, doctor_id, bed_id, admission_date, discharge_date, diagnosis, status) VALUES (29, 9, 19, DATE '2026-03-05', DATE '2026-03-12', 'Skin biopsy recovery', 'Discharged');

-- Update bed status for active admissions
UPDATE bed SET bed_status = 'Occupied' WHERE bed_id IN (1, 3, 5, 7, 9, 11);

COMMIT;



