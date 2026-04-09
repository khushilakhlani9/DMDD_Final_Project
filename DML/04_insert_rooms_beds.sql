-- =============================================
-- DML: ROOMS (50) AND BEDS (75)
-- 25 rooms with 2 beds = 50 beds
-- 25 rooms with 1 bed = 25 beds
-- Total: 50 rooms, 75 beds
-- =============================================

-- 25 General rooms with 2 beds each (Floor 1-2)
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G101', 'General', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G102', 'General', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G103', 'General', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G104', 'General', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G105', 'General', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G201', 'General', 2, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G202', 'General', 2, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G203', 'General', 2, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G204', 'General', 2, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G205', 'General', 2, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G301', 'General', 3, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G302', 'General', 3, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G303', 'General', 3, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G304', 'General', 3, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G305', 'General', 3, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G401', 'General', 4, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G402', 'General', 4, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G403', 'General', 4, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G404', 'General', 4, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G405', 'General', 4, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G501', 'General', 5, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G502', 'General', 5, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G503', 'General', 5, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G504', 'General', 5, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('G505', 'General', 5, 'Y');

-- 10 ICU rooms with 1 bed each (Floor 6)
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I601', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I602', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I603', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I604', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I605', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I606', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I607', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I608', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I609', 'ICU', 6, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('I610', 'ICU', 6, 'Y');

-- 10 Private rooms with 1 bed each (Floor 7)
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P701', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P702', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P703', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P704', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P705', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P706', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P707', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P708', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P709', 'Private', 7, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('P710', 'Private', 7, 'Y');

-- 5 Emergency rooms with 1 bed each (Floor 1)
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('E101', 'Emergency', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('E102', 'Emergency', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('E103', 'Emergency', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('E104', 'Emergency', 1, 'Y');
INSERT INTO room (room_number, room_type, floor, is_active) VALUES ('E105', 'Emergency', 1, 'Y');

COMMIT;

-- =============================================
-- BEDS
-- General rooms (1-25): 2 beds each = 50 beds
-- ICU rooms (26-35): 1 bed each = 10 beds
-- Private rooms (36-45): 1 bed each = 10 beds
-- Emergency rooms (46-50): 1 bed each = 5 beds
-- Total: 75 beds
-- =============================================

-- General room 1
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 1, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 1, 'Available');
-- General room 2
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 2, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 2, 'Available');
-- General room 3
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 3, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 3, 'Available');
-- General room 4
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 4, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 4, 'Available');
-- General room 5
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 5, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 5, 'Available');
-- General room 6
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 6, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 6, 'Available');
-- General room 7
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 7, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 7, 'Available');
-- General room 8
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 8, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 8, 'Available');
-- General room 9
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 9, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 9, 'Available');
-- General room 10
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 10, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 10, 'Available');
-- General room 11
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 11, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 11, 'Available');
-- General room 12
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 12, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 12, 'Available');
-- General room 13
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 13, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 13, 'Available');
-- General room 14
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 14, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 14, 'Available');
-- General room 15
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 15, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 15, 'Available');
-- General room 16
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 16, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 16, 'Available');
-- General room 17
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 17, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 17, 'Available');
-- General room 18
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 18, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 18, 'Available');
-- General room 19
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 19, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 19, 'Available');
-- General room 20
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 20, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 20, 'Available');
-- General room 21
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 21, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 21, 'Available');
-- General room 22
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 22, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 22, 'Available');
-- General room 23
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 23, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 23, 'Available');
-- General room 24
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 24, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 24, 'Available');
-- General room 25
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 25, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B2', 25, 'Available');

-- ICU rooms (26-35) - 1 bed each
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 26, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 27, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 28, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 29, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 30, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 31, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 32, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 33, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 34, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 35, 'Available');

-- Private rooms (36-45) - 1 bed each
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 36, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 37, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 38, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 39, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 40, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 41, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 42, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 43, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 44, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 45, 'Available');

-- Emergency rooms (46-50) - 1 bed each
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 46, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 47, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 48, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 49, 'Available');
INSERT INTO bed (bed_number, room_id, bed_status) VALUES ('B1', 50, 'Available');

COMMIT;





























