

INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (23, 21, 200.00, 40.00, 160.00, DATE '2026-03-10', 'Paid', 1);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (24, 22, 300.00, 90.00, 210.00, DATE '2026-03-11', 'Paid', 2);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (25, 23, 250.00, 62.50, 187.50, DATE '2026-03-12', 'Paid', 3);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (26, 24, 180.00, 63.00, 117.00, DATE '2026-03-13', 'Paid', 4);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (27, 25, 150.00, 22.50, 127.50, DATE '2026-03-14', 'Paid', 5);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (28, 26, 400.00, 160.00, 240.00, DATE '2026-03-15', 'Paid', 6);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (29, 27, 220.00, 22.00, 198.00, DATE '2026-03-16', 'Paid', 7);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (30, 28, 350.00, 0.00, 350.00, DATE '2026-03-17', 'Paid', NULL);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (31, 29, 500.00, 0.00, 500.00, DATE '2026-03-18', 'Partially Paid', NULL);
INSERT INTO billing (patient_id, appointment_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (32, 30, 275.00, 82.50, 192.50, DATE '2026-03-19', 'Paid', 2);
INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (20, 9, 5000.00, 1000.00, 4000.00, DATE '2026-03-25', 'Paid', 10);
INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (23, 10, 7500.00, 1875.00, 5625.00, DATE '2026-03-22', 'Partially Paid', 3);
INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (26, 11, 12000.00, 4200.00, 7800.00, DATE '2026-03-18', 'Paid', 4);
INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (29, 12, 3000.00, 300.00, 2700.00, DATE '2026-03-12', 'Paid', 7);
INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (2, 3, 4500.00, 900.00, 3600.00, DATE '2026-04-09', 'Pending', 1);
INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (5, 4, 3500.00, 525.00, 2975.00, DATE '2026-04-09', 'Pending', 5);
INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id) VALUES (8, 5, 8000.00, 0.00, 8000.00, DATE '2026-04-09', 'Pending', NULL);
COMMIT;





INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (35, DATE '2026-03-10', 160.00, 'Insurance', 'TXN-001');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (36, DATE '2026-03-11', 210.00, 'Card', 'TXN-002');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (37, DATE '2026-03-12', 187.50, 'Insurance', 'TXN-003');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (38, DATE '2026-03-13', 117.00, 'Cash', 'TXN-004');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (39, DATE '2026-03-14', 127.50, 'Card', 'TXN-005');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (40, DATE '2026-03-15', 240.00, 'Insurance', 'TXN-006');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (41, DATE '2026-03-16', 198.00, 'Online', 'TXN-007');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (42, DATE '2026-03-17', 350.00, 'Cash', 'TXN-008');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (43, DATE '2026-03-18', 250.00, 'Card', 'TXN-009');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (44, DATE '2026-03-19', 192.50, 'Insurance', 'TXN-010');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (45, DATE '2026-03-25', 4000.00, 'Insurance', 'TXN-011');
INSERT INTO payment (bill_id, payment_date, amount_paid, payment_method, transaction_reference) VALUES (46, DATE '2026-03-22', 3000.00, 'Card', 'TXN-012');
COMMIT;

