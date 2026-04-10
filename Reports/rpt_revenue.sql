-- =============================================
-- REPORT: Revenue Report
-- Total billed, discounts, net amount, payments
-- =============================================

SELECT 
    TO_CHAR(b.bill_date, 'YYYY-MM') AS bill_month,
    COUNT(b.bill_id) AS total_bills,
    SUM(b.total_amount) AS total_billed,
    SUM(b.insurance_discount) AS total_discounts,
    SUM(b.net_amount) AS total_net,
    NVL(SUM(py.total_paid), 0) AS total_collected,
    SUM(b.net_amount) - NVL(SUM(py.total_paid), 0) AS outstanding_balance,
    SUM(CASE WHEN b.bill_status = 'Paid' THEN 1 ELSE 0 END) AS paid_bills,
    SUM(CASE WHEN b.bill_status = 'Partially Paid' THEN 1 ELSE 0 END) AS partial_bills,
    SUM(CASE WHEN b.bill_status = 'Pending' THEN 1 ELSE 0 END) AS pending_bills
FROM billing b
LEFT JOIN (
    SELECT bill_id, SUM(amount_paid) AS total_paid
    FROM payment
    GROUP BY bill_id
) py ON b.bill_id = py.bill_id
GROUP BY TO_CHAR(b.bill_date, 'YYYY-MM')
ORDER BY bill_month;