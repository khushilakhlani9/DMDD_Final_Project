-- =============================================
-- DML: LOOKUP DATA
-- Specializations, Departments, Insurance, User Roles, Rooms
-- =============================================

-- SPECIALIZATIONS (8)
INSERT INTO specialization (spec_name) VALUES ('Cardiology');
INSERT INTO specialization (spec_name) VALUES ('Neurology');
INSERT INTO specialization (spec_name) VALUES ('Orthopedics');
INSERT INTO specialization (spec_name) VALUES ('Pediatrics');
INSERT INTO specialization (spec_name) VALUES ('Dermatology');
INSERT INTO specialization (spec_name) VALUES ('Oncology');
INSERT INTO specialization (spec_name) VALUES ('Psychiatry');
INSERT INTO specialization (spec_name) VALUES ('General Surgery');

-- DEPARTMENTS (8)
INSERT INTO department (dept_name, location, phone) VALUES ('Cardiology Dept', 'Building A Floor 1', '555-0101');
INSERT INTO department (dept_name, location, phone) VALUES ('Neurology Dept', 'Building A Floor 2', '555-0102');
INSERT INTO department (dept_name, location, phone) VALUES ('Orthopedics Dept', 'Building B Floor 1', '555-0103');
INSERT INTO department (dept_name, location, phone) VALUES ('Pediatrics Dept', 'Building B Floor 2', '555-0104');
INSERT INTO department (dept_name, location, phone) VALUES ('Dermatology Dept', 'Building C Floor 1', '555-0105');
INSERT INTO department (dept_name, location, phone) VALUES ('Oncology Dept', 'Building C Floor 2', '555-0106');
INSERT INTO department (dept_name, location, phone) VALUES ('Psychiatry Dept', 'Building D Floor 1', '555-0107');
INSERT INTO department (dept_name, location, phone) VALUES ('Surgery Dept', 'Building D Floor 2', '555-0108');

-- INSURANCE (10 providers)
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('BlueCross', 'POL-1001', 20.00, 50000.00, DATE '2027-12-31', 'Y', '800-0001');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('Aetna', 'POL-1002', 30.00, 75000.00, DATE '2027-06-30', 'Y', '800-0002');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('Cigna', 'POL-1003', 25.00, 60000.00, DATE '2027-09-30', 'Y', '800-0003');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('UnitedHealth', 'POL-1004', 35.00, 80000.00, DATE '2028-01-31', 'Y', '800-0004');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('Humana', 'POL-1005', 15.00, 40000.00, DATE '2027-03-31', 'Y', '800-0005');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('Kaiser', 'POL-1006', 40.00, 100000.00, DATE '2028-06-30', 'Y', '800-0006');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('Molina', 'POL-1007', 10.00, 30000.00, DATE '2026-12-31', 'Y', '800-0007');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('Anthem', 'POL-1008', 22.00, 55000.00, DATE '2027-11-30', 'N', '800-0008');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('CareFirst', 'POL-1009', 28.00, 65000.00, DATE '2027-08-31', 'Y', '800-0009');
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated, contact_phone) VALUES ('WellPoint', 'POL-1010', 18.00, 45000.00, DATE '2026-09-30', 'N', '800-0010');

-- USER ROLES (2)
INSERT INTO user_role (role_name, access_level, description) VALUES ('Admin', 'Full', 'Full access to all system features');
INSERT INTO user_role (role_name, access_level, description) VALUES ('Operator', 'Execute', 'Can execute procedures and view data only');

COMMIT;