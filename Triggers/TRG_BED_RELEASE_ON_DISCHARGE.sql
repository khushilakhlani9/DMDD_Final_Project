CREATE OR REPLACE TRIGGER trg_bed_release_on_discharge
AFTER UPDATE OF status ON admission
FOR EACH ROW
BEGIN
    IF :OLD.status = 'Active' AND :NEW.status = 'Discharged' THEN
        UPDATE bed
        SET bed_status = 'Available'
        WHERE bed_id = :OLD.bed_id;
    END IF;
END;
/