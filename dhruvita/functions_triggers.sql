USE lifelink;

DELIMITER //

CREATE TRIGGER after_appointment_cancel
AFTER UPDATE ON Appointment
FOR EACH ROW
BEGIN
    IF OLD.status <> 'Cancelled'
       AND NEW.status = 'Cancelled' THEN

        INSERT INTO Appointment_Cancellation_History
        (appointment_id, cancellation_reason)
        VALUES
        (NEW.appointment_id, NEW.cancellation_reason);

    END IF;
END //

DELIMITER ;



