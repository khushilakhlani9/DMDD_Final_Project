# Business Rules Documentation
## DMDD Final Project — Hospital Management System
### Team: Khushi Lakhlani & Rohan Dhall
### Module: Doctor Management

---

## 1. Doctor Management Rules

### Rule 1: Doctor cannot belong to multiple departments
- **Description:** Each doctor is assigned to exactly one department.
- **Enforcement:** Single dept_id foreign key in the Doctor table. No junction table exists between Doctor and Department, making it structurally impossible for a doctor to belong to more than one department.
- **Procedures:** sp_add_doctor and sp_update_doctor validate that the department exists before inserting or updating.

### Rule 2: Doctor schedule cannot overlap
- **Description:** A doctor cannot have two schedule entries on the same day with overlapping time ranges.
- **Enforcement:** sp_manage_schedule procedure checks for overlapping time ranges before inserting. The procedure compares the new start_time and end_time against existing entries for the same doctor and day using the condition: new_start < existing_end AND new_end > existing_start.

### Rule 3: Appointment cannot be scheduled during doctor vacation
- **Description:** If a doctor has a registered vacation period, no appointment can be booked during those dates.
- **Enforcement:** sp_book_appointment calls fn_is_doctor_available which checks the doctor_vacation table. sp_add_vacation also checks for existing scheduled appointments before allowing a vacation to be registered.

---

## 2. Appointment Management Rules

### Rule 4: No duplicate booking
- **Description:** A doctor cannot have two scheduled appointments at the same date and time.
- **Enforcement:** sp_book_appointment checks for existing appointments with the same doctor_id, appointment_date, appointment_time, and status = 'Scheduled' before inserting.

### Rule 5: Maximum 5 appointments per doctor per day
- **Description:** A doctor can have at most 5 scheduled appointments on any single day.
- **Enforcement:** fn_is_doctor_available counts existing scheduled appointments for the doctor on the given date and rejects if count >= 5.

### Rule 6: Appointment status changes are tracked
- **Description:** Every time an appointment status changes, the previous state is logged in the appointment_history table.
- **Enforcement:** sp_update_appointment_status procedure logs the old values into appointment_history before updating the status.

---

## 3. Admission & Bed Management Rules

### Rule 7: One bed can only be assigned to one active admission
- **Description:** A bed that is currently occupied cannot be assigned to another patient.
- **Enforcement:** Transaction validation checks bed_status before inserting an admission. If bed_status is not 'Available', the transaction is rolled back.

### Rule 8: Bed is automatically released on discharge
- **Description:** When a patient is discharged, their bed status changes from 'Occupied' to 'Available'.
- **Enforcement:** trg_bed_release_on_discharge trigger fires AFTER UPDATE on admission. When status changes from 'Active' to 'Discharged', the trigger updates the bed to 'Available'. We used a trigger here because bed release must happen automatically on every discharge regardless of which user or application performs the update. A procedure would require every caller to remember to release the bed separately.

### Rule 9: Bill auto-generates on discharge
- **Description:** When a patient is discharged, a bill is automatically created.
- **Enforcement:** sp_discharge_patient procedure handles discharge, bed release, and bill generation in a single transaction.

---

## 4. Billing & Payment Rules

### Rule 10: Insurance discount must apply correctly
- **Description:** If a patient has validated insurance, the coverage percentage is applied as a discount on the bill.
- **Enforcement:** sp_discharge_patient and transaction validation scripts check insurance is_validated flag and apply coverage_percentage to calculate the discount. Unvalidated insurance receives zero discount.

---

## 5. Security Rules

### Rule 11: Role-based access control
- **Description:** Two roles exist — Admin (full access) and Operator (execute and select only).
- **Enforcement:** hospital_admin role is granted SELECT, INSERT, UPDATE, DELETE on all tables plus EXECUTE on all procedures. hospital_operator role is granted SELECT on all tables and EXECUTE on procedures only. No direct DML access for operators.

---

## 6. Trigger Justification

We used only ONE trigger in this project (trg_bed_release_on_discharge) because:
- All other business rules are enforced through stored procedures, giving us explicit control over when and how rules are applied.
- The bed release trigger is justified because it is a side-effect action that must happen automatically whenever an admission status changes to 'Discharged', regardless of how the update is performed (via procedure, direct SQL, or any application).
- Using a procedure for this would risk beds remaining 'Occupied' if someone updates the admission status directly without calling the procedure.

---

## 7. Stored Procedures Summary

| Procedure/Function | Purpose | Business Rules Enforced |
|---|---|---|
| sp_add_doctor | Add new doctor profile | Validates department, specialization, duplicate email |
| sp_update_doctor | Update doctor details | Validates department, specialization, duplicate email |
| sp_manage_schedule | Add working hours | Prevents overlapping schedules |
| sp_add_vacation | Record vacation period | Checks for appointment conflicts |
| sp_book_appointment | Book an appointment | Duplicate booking, vacation check, max 5 per day |
| sp_update_appointment_status | Change appointment status | Logs history, validates transition |
| sp_discharge_patient | Discharge and generate bill | Releases bed, auto-generates bill with insurance |
| fn_is_doctor_available | Check doctor availability | Vacation, schedule, max appointment checks |
