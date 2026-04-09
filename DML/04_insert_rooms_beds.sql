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

