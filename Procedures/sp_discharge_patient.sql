CREATE OR REPLACE PROCEDURE sp_discharge_patient (
    p_admission_id    IN NUMBER,
    p_discharge_date  IN DATE DEFAULT SYSDATE
) AS
    v_admission_count NUMBER;
    v_status          VARCHAR2(20);
    v_bed_id          NUMBER;
    v_patient_id      NUMBER;
    v_insurance_id    NUMBER;
    v_coverage_pct    NUMBER;
    v_is_validated    CHAR(1);
    v_total_amount    NUMBER;
    v_discount        NUMBER;
    v_net_amount      NUMBER;
BEGIN
    -- Check admission exists
    SELECT COUNT(*) INTO v_admission_count FROM admission WHERE admission_id = p_admission_id;
    IF v_admission_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20070, 'Admission does not exist.');
    END IF;

    -- Get admission details
    SELECT status, bed_id, patient_id
    INTO v_status, v_bed_id, v_patient_id
    FROM admission
    WHERE admission_id = p_admission_id;

    -- Check if already discharged
    IF v_status = 'Discharged' THEN
        RAISE_APPLICATION_ERROR(-20071, 'Patient is already discharged.');
    END IF;

    -- Update admission status and discharge date
    UPDATE admission
    SET status = 'Discharged',
        discharge_date = p_discharge_date
    WHERE admission_id = p_admission_id;

    -- Release the bed (trigger also does this, but explicit is better)
    UPDATE bed
    SET bed_status = 'Available'
    WHERE bed_id = v_bed_id;

    -- Auto-generate bill
    v_total_amount := 5000.00; -- Base admission charge

    -- Check patient insurance
    BEGIN
        SELECT i.insurance_id, i.coverage_percentage, i.is_validated
        INTO v_insurance_id, v_coverage_pct, v_is_validated
        FROM patient p
        JOIN insurance i ON p.insurance_id = i.insurance_id
        WHERE p.patient_id = v_patient_id;

        IF v_is_validated = 'Y' THEN
            v_discount := v_total_amount * (v_coverage_pct / 100);
        ELSE
            v_discount := 0;
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_insurance_id := NULL;
            v_discount := 0;
    END;

    v_net_amount := v_total_amount - v_discount;

    INSERT INTO billing (patient_id, admission_id, total_amount, insurance_discount, net_amount, bill_date, bill_status, insurance_id)
    VALUES (v_patient_id, p_admission_id, v_total_amount, v_discount, v_net_amount, p_discharge_date, 'Pending', v_insurance_id);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Patient discharged successfully.');
    DBMS_OUTPUT.PUT_LINE('Bed ' || v_bed_id || ' released.');
    DBMS_OUTPUT.PUT_LINE('Bill generated: Total=' || v_total_amount || ' Discount=' || v_discount || ' Net=' || v_net_amount);

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/