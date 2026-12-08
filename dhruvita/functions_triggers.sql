USE lifelink;

DELIMITER //
DROP TRIGGER IF EXISTS after_appointment_cancel //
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




DELIMITER //
DROP FUNCTION IF EXISTS CountPatientAppointments //
CREATE FUNCTION CountPatientAppointments(
    p_patient_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total_appointments INT;

    SELECT COUNT(*)
    INTO total_appointments
    FROM Appointment
    WHERE patient_id = p_patient_id;

    RETURN total_appointments;
END //

DELIMITER ;
