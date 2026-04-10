-- =============================================
-- DML: PRESCRIPTIONS
-- =============================================

INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (23, 1, 21, DATE '2026-03-10', 'Blood pressure management');
INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (24, 2, 22, DATE '2026-03-11', 'Heart rhythm medication');
INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (25, 3, 23, DATE '2026-03-12', 'Migraine prevention');
INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (26, 5, 24, DATE '2026-03-13', 'Pain management post cast');
INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (27, 7, 25, DATE '2026-03-14', 'Vitamin supplements');
INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (28, 9, 26, DATE '2026-03-15', 'Skin care routine');
INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (29, 11, 27, DATE '2026-03-16', 'Post biopsy care');
INSERT INTO prescription (patient_id, doctor_id, appointment_id, prescription_date, notes) VALUES (30, 13, 28, DATE '2026-03-17', 'Anti-anxiety medication');
INSERT INTO prescription (patient_id, doctor_id, admission_id, prescription_date, notes) VALUES (2, 1, 3, DATE '2026-04-05', 'Cardiac monitoring medication');
INSERT INTO prescription (patient_id, doctor_id, admission_id, prescription_date, notes) VALUES (5, 3, 4, DATE '2026-04-06', 'IV migraine treatment');
COMMIT;