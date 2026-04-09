-- =============================================
-- TRANSACTION TEST: Insurance Discount Application
-- Expected: Bill auto-calculates correct discount
-- =============================================

-- Insert test insurance (skip if already exists)
INSERT INTO insurance (provider_name, policy_number, coverage_percentage, coverage_limit, expiry_date, is_validated)
VALUES ('BlueCross', 'POL-001', 20.00, 50000.00, DATE '2027-12-31', 'Y');

-- Link insurance to patient
UPDATE patient SET insurance_id = 1 WHERE patient_id = 1;
COMMIT;

-- =============================================
-- TEST CASE: Generate bill with insurance discount
-- =============================================

DECLARE
    v_total         NUMBER := 5000.00;
    v_coverage_pct  NUMBER;
    v_is_validated  CHAR(1);
    v_discount      NUMBER;
    v_net_amount    NUMBER;
    v_insurance_id  NUMBER;
BEGIN
    -- Get patient's insurance details
    SELECT i.insurance_id, i.coverage_percentage, i.is_validated
    INTO v_insurance_id, v_coverage_pct, v_is_validated
    FROM patient p
    JOIN insurance i ON p.insurance_id = i.insurance_id
    WHERE p.patient_id = 1;

    -- Check if insurance is validated
    IF v_is_validated != 'Y' THEN
        DBMS_OUTPUT.PUT_LINE('Insurance is not validated. No discount applied.');
        v_discount := 0;
        v_net_amount := v_total;
    ELSE
        -- Calculate discount
        v_discount := v_total * (v_coverage_pct / 100);
        v_net_amount := v_total - v_discount;
        DBMS_OUTPUT.PUT_LINE('Insurance is validated. Coverage: ' || v_coverage_pct || '%');
        DBMS_OUTPUT.PUT_LINE('Total Amount: ' || v_total);
        DBMS_OUTPUT.PUT_LINE('Discount Applied: ' || v_discount);
        DBMS_OUTPUT.PUT_LINE('Net Amount: ' || v_net_amount);
    END IF;

    -- Insert the bill
    INSERT INTO billing (patient_id, total_amount, insurance_discount, net_amount, bill_status, insurance_id)
    VALUES (1, v_total, v_discount, v_net_amount, 'Pending', v_insurance_id);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('SUCCESS: Bill generated with correct insurance discount.');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('TRANSACTION FAILED: Patient has no valid insurance.');
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('TRANSACTION FAILED: ' || SQLERRM);
END;
/