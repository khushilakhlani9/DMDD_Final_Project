# Test Case Report

## DMDD Final Project — Hospital Management System

### Team MedBase: Khushi Lakhlani & Rohan Dhall

---

## Test Case 1: Duplicate Booking Prevention

| Field | Details |
|---|---|
| **Test ID** | TC-001 |
| **Description** | Attempt to book the same doctor at the same date and time twice |
| **Procedure Used** | `sp_book_appointment` |
| **Input** | Doctor ID: 1, Date: 2026-04-20, Time: 10:00, Patient: 2 (first), Patient: 3 (second) |
| **Expected Result** | First booking succeeds, second booking fails with duplicate error |
| **Actual Result** | First booking inserted successfully. Second booking raised ORA-20051: Duplicate booking detected |
| **Status** | ✅ PASS |

---

## Test Case 2: Occupied Bed Assignment Failure

| Field | Details |
|---|---|
| **Test ID** | TC-002 |
| **Description** | Attempt to assign a bed that is already occupied to a new patient |
| **Input** | Bed ID: 1 (already occupied), New Patient ID: 2 |
| **Expected Result** | Transaction fails and rolls back with bed occupied error |
| **Actual Result** | Transaction raised ORA-20061: BED OCCUPIED. Admission was not created. Bed remained occupied by original patient |
| **Status** | ✅ PASS |

---

## Test Case 3: Insurance Discount Application

| Field | Details |
|---|---|
| **Test ID** | TC-003 |
| **Description** | Generate a bill for a patient with validated insurance and verify correct discount |
| **Input** | Patient ID: 1, Insurance: BlueCross (20% coverage), Total Amount: 5000.00 |
| **Expected Result** | Discount = 1000.00, Net Amount = 4000.00 |
| **Actual Result** | Bill generated with Insurance Discount: 1000.00, Net Amount: 4000.00. Insurance validated flag checked correctly |
| **Status** | ✅ PASS |

---

## Test Case 4: Booking During Doctor Vacation

| Field | Details |
|---|---|
| **Test ID** | TC-004 |
| **Description** | Attempt to book an appointment during a doctor's registered vacation period |
| **Procedure Used** | `sp_book_appointment` → `fn_is_doctor_available` |
| **Input** | Doctor ID: 1 (vacation May 1-7), Date: 2026-05-03, Time: 10:00 |
| **Expected Result** | Booking fails with vacation error |
| **Actual Result** | Transaction raised ORA-20050: NOT AVAILABLE - Doctor is on vacation. Appointment was not created |
| **Status** | ✅ PASS |

---

## Test Case 5: Maximum 5 Appointments Per Day

| Field | Details |
|---|---|
| **Test ID** | TC-005 |
| **Description** | Book 6 appointments for the same doctor on the same day |
| **Procedure Used** | `sp_book_appointment` → `fn_is_doctor_available` |
| **Input** | Doctor ID: 2, Date: 2026-05-12, 6 different patients at different times |
| **Expected Result** | First 5 bookings succeed, 6th fails with max appointments error |
| **Actual Result** | Appointments 1-5 inserted successfully. Appointment 6 raised ORA-20050: NOT AVAILABLE - Doctor has reached max 5 appointments. Count confirmed as 5 |
| **Status** | ✅ PASS |

---

## Test Case 6: Schedule Overlap Prevention

| Field | Details |
|---|---|
| **Test ID** | TC-006 |
| **Description** | Attempt to add an overlapping schedule for the same doctor on the same day |
| **Procedure Used** | `sp_manage_schedule` |
| **Input** | Doctor ID: 1, Day: Monday, New schedule 10:00-14:00 (overlaps existing 09:00-17:00) |
| **Expected Result** | Schedule insertion fails with overlap error |
| **Actual Result** | Procedure raised ORA-20022: Schedule overlaps with an existing schedule for this doctor on Monday |
| **Status** | ✅ PASS |

---

## Test Case 7: Discharge Patient End-to-End

| Field | Details |
|---|---|
| **Test ID** | TC-007 |
| **Description** | Discharge an active patient and verify bed release and bill generation |
| **Procedure Used** | `sp_discharge_patient` |
| **Input** | Admission ID of an active admission |
| **Expected Result** | Admission status changes to Discharged, bed status changes to Available, bill is auto-generated with correct insurance discount |
| **Actual Result** | Patient discharged successfully. Bed released. Bill generated with correct insurance discount applied |
| **Status** | ✅ PASS |

---

## Summary

| Total Tests | Passed | Failed |
|---|---|---|
| 7 | 7 | 0 |

All business rules are enforced correctly through stored procedures, one trigger, and constraint checks. Transaction rollbacks work as expected for all failure scenarios.
