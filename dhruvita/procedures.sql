
USE lifelink;


DELIMITER //
DROP PROCEDURE IF EXISTS RegisterPatient //
CREATE PROCEDURE RegisterPatient(
    IN p_name VARCHAR(100),
    IN p_age INT,
    IN p_gender VARCHAR(20),
    IN p_phone VARCHAR(15),
    IN p_email VARCHAR(100),
    IN p_address VARCHAR(255)
)
BEGIN
    IF p_name IS NULL OR TRIM(p_name) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Patient name is required';

    ELSEIF p_age < 0 OR p_age > 120 OR p_age IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid patient age';

    ELSEIF p_gender IS NULL OR TRIM(p_gender) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Gender is required';

    ELSEIF p_phone IS NULL OR TRIM(p_phone) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Phone number is required';

    ELSEIF EXISTS (
        SELECT 1 FROM Patient
        WHERE phone = p_phone
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Phone number already registered';

    ELSE
        INSERT INTO Patient
        (patient_name, age, gender, phone, email, address)
        VALUES
        (p_name, p_age, p_gender, p_phone, p_email, p_address);
    END IF;
END //

DELIMITER ;



DELIMITER //

DROP PROCEDURE IF EXISTS BookAppointment //

CREATE PROCEDURE BookAppointment(
    IN p_patient_id INT,
    IN p_doctor_id INT,
    IN p_date DATE,
    IN p_time TIME
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Patient
        WHERE patient_id = p_patient_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Patient does not exist';

    ELSEIF p_date IS NULL OR p_date < CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid appointment date';

    ELSEIF p_time IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment time is required';

    ELSE
        INSERT INTO Appointment
        (patient_id, doctor_id, appointment_date, appointment_time)
        VALUES
        (p_patient_id, p_doctor_id, p_date, p_time);
    END IF;
END //

DELIMITER ;





DELIMITER //

DROP PROCEDURE IF EXISTS CancelAppointment //

CREATE PROCEDURE CancelAppointment(
    IN p_appointment_id INT,
    IN p_reason VARCHAR(255)
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Appointment
        WHERE appointment_id = p_appointment_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment does not exist';

    ELSEIF EXISTS (
        SELECT 1
        FROM Appointment
        WHERE appointment_id = p_appointment_id
        AND status = 'Cancelled'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment is already cancelled';

    ELSEIF p_reason IS NULL OR TRIM(p_reason) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cancellation reason is required';

    ELSE
        UPDATE Appointment
        SET status = 'Cancelled',
            cancellation_reason = p_reason
        WHERE appointment_id = p_appointment_id;
    END IF;
END //

DELIMITER ;
