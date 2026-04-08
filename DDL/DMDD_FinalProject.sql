
-- =============================================
-- DMDD FINAL PROJECT — DDL SCRIPT
-- Team: Khushi Lakhlani & Rohan Dhall
-- Module: Doctor Management
-- =============================================

-- =============================================
-- 1. SPECIALIZATION (no dependencies)
-- =============================================
CREATE TABLE specialization (
    spec_id       NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    spec_name     VARCHAR2(100) NOT NULL UNIQUE,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- 2. DEPARTMENT (no dependencies)
-- =============================================
CREATE TABLE department (
    dept_id       NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dept_name     VARCHAR2(100) NOT NULL UNIQUE,
    location      VARCHAR2(200),
    phone         VARCHAR2(20),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- 3. INSURANCE (no dependencies)
-- =============================================
CREATE TABLE insurance (
    insurance_id        NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    provider_name       VARCHAR2(100) NOT NULL,
    policy_number       VARCHAR2(50) NOT NULL UNIQUE,
    coverage_percentage NUMBER(5,2) CHECK (coverage_percentage BETWEEN 0 AND 100),
    coverage_limit      NUMBER(10,2),
    expiry_date         DATE NOT NULL,
    is_validated        CHAR(1) DEFAULT 'N' CHECK (is_validated IN ('Y','N')),
    contact_phone       VARCHAR2(20)
);

-- =============================================
-- 4. USER_ROLE (no dependencies)
-- =============================================
CREATE TABLE user_role (
    role_id       NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    role_name     VARCHAR2(20) NOT NULL CHECK (role_name IN ('Admin','Operator')),
    access_level  VARCHAR2(20) NOT NULL CHECK (access_level IN ('Full','Execute')),
    description   VARCHAR2(200)
);

-- =============================================
-- 5. ROOM (no dependencies)
-- =============================================
CREATE TABLE room (
    room_id       NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    room_number   VARCHAR2(10) NOT NULL UNIQUE,
    room_type     VARCHAR2(20) NOT NULL CHECK (room_type IN ('General','ICU','Private','Emergency')),
    floor         NUMBER NOT NULL,
    is_active     CHAR(1) DEFAULT 'Y' CHECK (is_active IN ('Y','N'))
);

-- =============================================
-- 6. DOCTOR (depends on department, specialization)
-- =============================================
CREATE TABLE doctor (
    doctor_id     NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name    VARCHAR2(50) NOT NULL,
    last_name     VARCHAR2(50) NOT NULL,
    dept_id       NUMBER NOT NULL,
    spec_id       NUMBER NOT NULL,
    phone         VARCHAR2(20) NOT NULL,
    email         VARCHAR2(100) UNIQUE,
    hire_date     DATE DEFAULT SYSDATE,
    is_active     CHAR(1) DEFAULT 'Y' CHECK (is_active IN ('Y','N')),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_doctor_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id),
    CONSTRAINT fk_doctor_spec FOREIGN KEY (spec_id) REFERENCES specialization(spec_id)
);

-- =============================================
-- 7. PATIENT (depends on insurance)
-- =============================================
CREATE TABLE patient (
    patient_id    NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name    VARCHAR2(50) NOT NULL,
    last_name     VARCHAR2(50) NOT NULL,
    dob           DATE NOT NULL,
    gender        VARCHAR2(10) CHECK (gender IN ('Male','Female','Other')),
    phone         VARCHAR2(20) NOT NULL,
    email         VARCHAR2(100),
    address       VARCHAR2(300),
    insurance_id  NUMBER,
    guardian_name VARCHAR2(100),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_patient_insurance FOREIGN KEY (insurance_id) REFERENCES insurance(insurance_id)
);

-- =============================================
-- 8. BED (depends on room)
-- =============================================
CREATE TABLE bed (
    bed_id        NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    bed_number    VARCHAR2(10) NOT NULL,
    room_id       NUMBER NOT NULL,
    bed_status    VARCHAR2(20) DEFAULT 'Available' CHECK (bed_status IN ('Available','Occupied','Maintenance')),
    CONSTRAINT fk_bed_room FOREIGN KEY (room_id) REFERENCES room(room_id),
    CONSTRAINT uq_bed_room UNIQUE (bed_number, room_id)
);

-- =============================================
-- 9. STAFF (depends on department)
-- =============================================
CREATE TABLE staff (
    staff_id      NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name    VARCHAR2(50) NOT NULL,
    last_name     VARCHAR2(50) NOT NULL,
    role          VARCHAR2(50) NOT NULL,
    phone         VARCHAR2(20),
    email         VARCHAR2(100),
    hire_date     DATE DEFAULT SYSDATE,
    dept_id       NUMBER,
    is_active     CHAR(1) DEFAULT 'Y' CHECK (is_active IN ('Y','N')),
    CONSTRAINT fk_staff_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);