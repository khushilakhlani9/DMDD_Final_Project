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

-- =============================================
-- PRESCRIPTION DETAILS
-- =============================================

INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (1, 'Lisinopril', '10mg', 'Once daily', '30 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (1, 'Aspirin', '81mg', 'Once daily', '30 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (2, 'Metoprolol', '25mg', 'Twice daily', '14 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (3, 'Sumatriptan', '50mg', 'As needed', '30 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (3, 'Topiramate', '25mg', 'Once daily', '60 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (4, 'Ibuprofen', '400mg', 'Three times daily', '10 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (5, 'Vitamin D', '1000IU', 'Once daily', '90 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (6, 'Hydrocortisone Cream', '1%', 'Twice daily', '14 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (7, 'Acetaminophen', '500mg', 'As needed', '7 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (8, 'Sertraline', '50mg', 'Once daily', '30 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (9, 'Nitroglycerin', '0.4mg', 'As needed', '30 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (9, 'Atorvastatin', '20mg', 'Once daily', '30 days');
INSERT INTO prescription_detail (prescription_id, medication_name, dosage, frequency, duration) VALUES (10, 'Ketorolac IV', '30mg', 'Every 6 hours', '3 days');

-- =============================================
-- STAFF (5 members)
-- =============================================

INSERT INTO staff (first_name, last_name, role, phone, email, dept_id, is_active) VALUES ('Nancy', 'Drew', 'Receptionist', '555-3001', 'nancy.drew@hospital.com', 1, 'Y');
INSERT INTO staff (first_name, last_name, role, phone, email, dept_id, is_active) VALUES ('Tom', 'Hardy', 'Nurse', '555-3002', 'tom.hardy@hospital.com', 2, 'Y');
INSERT INTO staff (first_name, last_name, role, phone, email, dept_id, is_active) VALUES ('Lisa', 'Ray', 'Lab Technician', '555-3003', 'lisa.ray@hospital.com', 3, 'Y');
INSERT INTO staff (first_name, last_name, role, phone, email, dept_id, is_active) VALUES ('Mike', 'Stone', 'Pharmacist', '555-3004', 'mike.stone@hospital.com', 4, 'Y');
INSERT INTO staff (first_name, last_name, role, phone, email, dept_id, is_active) VALUES ('Sara', 'Lee', 'Admin Assistant', '555-3005', 'sara.lee@hospital.com', 5, 'Y');

-- =============================================
-- SYSTEM USERS (Admin + Operator)
-- =============================================

INSERT INTO system_user (username, password_hash, role_id, doctor_id, staff_id, is_active) VALUES ('admin_wilson', 'hashed_pw_001', 1, 1, NULL, 'Y');
INSERT INTO system_user (username, password_hash, role_id, doctor_id, staff_id, is_active) VALUES ('admin_chen', 'hashed_pw_002', 1, 2, NULL, 'Y');
INSERT INTO system_user (username, password_hash, role_id, doctor_id, staff_id, is_active) VALUES ('op_drew', 'hashed_pw_003', 2, NULL, 1, 'Y');
INSERT INTO system_user (username, password_hash, role_id, doctor_id, staff_id, is_active) VALUES ('op_hardy', 'hashed_pw_004', 2, NULL, 2, 'Y');

COMMIT;


