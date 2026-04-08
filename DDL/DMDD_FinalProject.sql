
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







-- =============================================
-- 10. DOCTOR_SCHEDULE (depends on doctor)
-- =============================================
CREATE TABLE doctor_schedule (
    schedule_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    doctor_id     NUMBER NOT NULL,
    day_of_week   VARCHAR2(10) NOT NULL CHECK (day_of_week IN ('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday')),
    start_time    TIMESTAMP NOT NULL,
    end_time      TIMESTAMP NOT NULL,
    CONSTRAINT fk_schedule_doctor FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    CONSTRAINT chk_schedule_time CHECK (end_time > start_time)
);

-- =============================================
-- 11. DOCTOR_VACATION (depends on doctor)
-- =============================================
CREATE TABLE doctor_vacation (
    vacation_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    doctor_id     NUMBER NOT NULL,
    start_date    DATE NOT NULL,
    end_date      DATE NOT NULL,
    reason        VARCHAR2(200),
    CONSTRAINT fk_vacation_doctor FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    CONSTRAINT chk_vacation_date CHECK (end_date >= start_date)
);

-- =============================================
-- 12. APPOINTMENT (depends on patient, doctor)
-- =============================================
CREATE TABLE appointment (
    appointment_id  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_id      NUMBER NOT NULL,
    doctor_id       NUMBER NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIMESTAMP NOT NULL,
    status          VARCHAR2(20) DEFAULT 'Scheduled' CHECK (status IN ('Scheduled','Completed','Cancelled','Rescheduled')),
    reason          VARCHAR2(300),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_appt_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    CONSTRAINT fk_appt_doctor FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

-- =============================================
-- 13. APPOINTMENT_HISTORY (depends on appointment)
-- =============================================
CREATE TABLE appointment_history (
    history_id      NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    appointment_id  NUMBER NOT NULL,
    previous_date   DATE,
    previous_time   TIMESTAMP,
    previous_status VARCHAR2(20),
    changed_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by      VARCHAR2(100),
    CONSTRAINT fk_history_appt FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id)
);

-- =============================================
-- 14. ADMISSION (depends on patient, doctor, bed)
-- =============================================
CREATE TABLE admission (
    admission_id          NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_id            NUMBER NOT NULL,
    doctor_id             NUMBER NOT NULL,
    bed_id                NUMBER NOT NULL,
    admission_date        DATE DEFAULT SYSDATE,
    discharge_date        DATE,
    diagnosis             VARCHAR2(300),
    status                VARCHAR2(20) DEFAULT 'Active' CHECK (status IN ('Active','Discharged','Transferred')),
    icu_approval_doctor_id NUMBER,
    CONSTRAINT fk_admission_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    CONSTRAINT fk_admission_doctor FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    CONSTRAINT fk_admission_bed FOREIGN KEY (bed_id) REFERENCES bed(bed_id),
    CONSTRAINT fk_admission_icu_doc FOREIGN KEY (icu_approval_doctor_id) REFERENCES doctor(doctor_id)
);

-- =============================================
-- 15. PRESCRIPTION (depends on patient, doctor, admission, appointment)
-- =============================================
CREATE TABLE prescription (
    prescription_id  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_id       NUMBER NOT NULL,
    doctor_id        NUMBER NOT NULL,
    admission_id     NUMBER,
    appointment_id   NUMBER,
    prescription_date DATE DEFAULT SYSDATE,
    notes            VARCHAR2(500),
    CONSTRAINT fk_rx_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    CONSTRAINT fk_rx_doctor FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    CONSTRAINT fk_rx_admission FOREIGN KEY (admission_id) REFERENCES admission(admission_id),
    CONSTRAINT fk_rx_appointment FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id)
);

-- =============================================
-- 16. PRESCRIPTION_DETAIL (depends on prescription)
-- =============================================
CREATE TABLE prescription_detail (
    detail_id       NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    prescription_id NUMBER NOT NULL,
    medication_name VARCHAR2(100) NOT NULL,
    dosage          VARCHAR2(50),
    frequency       VARCHAR2(50),
    duration        VARCHAR2(50),
    CONSTRAINT fk_rxdetail_rx FOREIGN KEY (prescription_id) REFERENCES prescription(prescription_id)
);

-- =============================================
-- 17. BILLING (depends on patient, admission, appointment, insurance)
-- =============================================
CREATE TABLE billing (
    bill_id           NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_id        NUMBER NOT NULL,
    admission_id      NUMBER,
    appointment_id    NUMBER,
    total_amount      NUMBER(10,2) NOT NULL,
    insurance_discount NUMBER(10,2) DEFAULT 0,
    net_amount        NUMBER(10,2) NOT NULL,
    bill_date         DATE DEFAULT SYSDATE,
    bill_status       VARCHAR2(20) DEFAULT 'Pending' CHECK (bill_status IN ('Pending','Partially Paid','Paid')),
    insurance_id      NUMBER,
    CONSTRAINT fk_bill_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    CONSTRAINT fk_bill_admission FOREIGN KEY (admission_id) REFERENCES admission(admission_id),
    CONSTRAINT fk_bill_appointment FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id),
    CONSTRAINT fk_bill_insurance FOREIGN KEY (insurance_id) REFERENCES insurance(insurance_id)
);

-- =============================================
-- 18. PAYMENT (depends on billing)
-- =============================================
CREATE TABLE payment (
    payment_id          NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    bill_id             NUMBER NOT NULL,
    payment_date        DATE DEFAULT SYSDATE,
    amount_paid         NUMBER(10,2) NOT NULL,
    payment_method      VARCHAR2(20) CHECK (payment_method IN ('Cash','Card','Insurance','Online')),
    transaction_reference VARCHAR2(100),
    CONSTRAINT fk_payment_bill FOREIGN KEY (bill_id) REFERENCES billing(bill_id)
);

-- =============================================
-- 19. SYSTEM_USER (depends on user_role, doctor, staff)
-- =============================================
CREATE TABLE system_user (
    user_id       NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username      VARCHAR2(50) NOT NULL UNIQUE,
    password_hash VARCHAR2(200) NOT NULL,
    role_id       NUMBER NOT NULL,
    doctor_id     NUMBER,
    staff_id      NUMBER,
    is_active     CHAR(1) DEFAULT 'Y' CHECK (is_active IN ('Y','N')),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_sysuser_role FOREIGN KEY (role_id) REFERENCES user_role(role_id),
    CONSTRAINT fk_sysuser_doctor FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    CONSTRAINT fk_sysuser_staff FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);