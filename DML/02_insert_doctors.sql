-- =============================================
-- DML: DOCTORS (15)
-- =============================================

INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('James', 'Wilson', 1, 1, '555-1001', 'james.wilson@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Sarah', 'Chen', 1, 1, '555-1002', 'sarah.chen@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Michael', 'Brown', 2, 2, '555-1003', 'michael.brown@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Emily', 'Davis', 2, 2, '555-1004', 'emily.davis@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Robert', 'Martinez', 3, 3, '555-1005', 'robert.martinez@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Lisa', 'Anderson', 3, 3, '555-1006', 'lisa.anderson@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('David', 'Taylor', 4, 4, '555-1007', 'david.taylor@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Jennifer', 'Thomas', 4, 4, '555-1008', 'jennifer.thomas@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('William', 'Jackson', 5, 5, '555-1009', 'william.jackson@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Amanda', 'White', 5, 5, '555-1010', 'amanda.white@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Daniel', 'Harris', 6, 6, '555-1011', 'daniel.harris@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Rachel', 'Clark', 6, 6, '555-1012', 'rachel.clark@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Kevin', 'Lewis', 7, 7, '555-1013', 'kevin.lewis@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Maria', 'Robinson', 7, 7, '555-1014', 'maria.robinson@hospital.com');
INSERT INTO doctor (first_name, last_name, dept_id, spec_id, phone, email) VALUES ('Thomas', 'Walker', 8, 8, '555-1015', 'thomas.walker@hospital.com');

-- =============================================
-- DOCTOR SCHEDULES (Mon-Fri for each doctor)
-- =============================================

-- Doctor 1 - James Wilson
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (1, 'Monday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (1, 'Wednesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (1, 'Friday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 13:00:00');

-- Doctor 2 - Sarah Chen
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (2, 'Tuesday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (2, 'Thursday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (2, 'Saturday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 14:00:00');

-- Doctor 3 - Michael Brown
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (3, 'Monday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 18:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (3, 'Wednesday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 18:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (3, 'Friday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 15:00:00');

-- Doctor 4 - Emily Davis
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (4, 'Monday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 14:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (4, 'Tuesday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 14:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (4, 'Thursday', TIMESTAMP '2026-01-01 12:00:00', TIMESTAMP '2026-01-01 18:00:00');

-- Doctor 5 - Robert Martinez
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (5, 'Tuesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (5, 'Wednesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (5, 'Friday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 13:00:00');

-- Doctor 6 - Lisa Anderson
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (6, 'Monday', TIMESTAMP '2026-01-01 07:00:00', TIMESTAMP '2026-01-01 15:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (6, 'Wednesday', TIMESTAMP '2026-01-01 07:00:00', TIMESTAMP '2026-01-01 15:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (6, 'Thursday', TIMESTAMP '2026-01-01 07:00:00', TIMESTAMP '2026-01-01 12:00:00');

-- Doctor 7 - David Taylor
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (7, 'Monday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (7, 'Tuesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (7, 'Friday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 14:00:00');

-- Doctor 8 - Jennifer Thomas
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (8, 'Wednesday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (8, 'Thursday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (8, 'Saturday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 13:00:00');

-- Doctor 9 - William Jackson
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (9, 'Monday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (9, 'Tuesday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (9, 'Thursday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 16:00:00');

-- Doctor 10 - Amanda White
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (10, 'Tuesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (10, 'Wednesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (10, 'Friday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 14:00:00');

-- Doctor 11 - Daniel Harris
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (11, 'Monday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (11, 'Wednesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (11, 'Friday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 15:00:00');

-- Doctor 12 - Rachel Clark
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (12, 'Tuesday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (12, 'Thursday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 16:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (12, 'Saturday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 14:00:00');

-- Doctor 13 - Kevin Lewis
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (13, 'Monday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 18:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (13, 'Wednesday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 18:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (13, 'Thursday', TIMESTAMP '2026-01-01 10:00:00', TIMESTAMP '2026-01-01 16:00:00');

-- Doctor 14 - Maria Robinson
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (14, 'Monday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 14:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (14, 'Tuesday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 14:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (14, 'Friday', TIMESTAMP '2026-01-01 08:00:00', TIMESTAMP '2026-01-01 13:00:00');

-- Doctor 15 - Thomas Walker
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (15, 'Tuesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (15, 'Wednesday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 17:00:00');
INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time) VALUES (15, 'Thursday', TIMESTAMP '2026-01-01 09:00:00', TIMESTAMP '2026-01-01 15:00:00');

-- =============================================
-- DOCTOR VACATIONS (some doctors have vacations)
-- =============================================

INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (1, DATE '2026-05-01', DATE '2026-05-07', 'Family vacation');
INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (3, DATE '2026-04-20', DATE '2026-04-25', 'Medical conference');
INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (5, DATE '2026-06-10', DATE '2026-06-15', 'Personal leave');
INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (7, DATE '2026-05-15', DATE '2026-05-20', 'Training workshop');
INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (9, DATE '2026-07-01', DATE '2026-07-10', 'Summer vacation');
INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (11, DATE '2026-04-15', DATE '2026-04-18', 'Sick leave');
INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (13, DATE '2026-08-01', DATE '2026-08-05', 'Research trip');
INSERT INTO doctor_vacation (doctor_id, start_date, end_date, reason) VALUES (15, DATE '2026-06-20', DATE '2026-06-25', 'Personal leave');

COMMIT;