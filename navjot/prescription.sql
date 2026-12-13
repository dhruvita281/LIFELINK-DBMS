

-- 1. CREATE PRESCRIPTION TABLE

CREATE TABLE IF NOT EXISTS Prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    prescription_date DATE NOT NULL,
    diagnosis VARCHAR(255),
    remarks VARCHAR(255),
    FOREIGN KEY (appointment_id)
        REFERENCES Appointment(appointment_id)
);


-- 2. INSERT PRESCRIPTION RECORDS

-- Exact records already used in MySQL Workbench

INSERT INTO Prescription
(prescription_id, appointment_id, prescription_date, diagnosis, remarks)
VALUES
(1, 1, '2026-12-10', 'Fever', 'Take medicines after food'),
(2, 2, '2026-12-10', 'Skin Allergy', 'Avoid allergens'),
(3, 3, '2026-12-11', 'Headache', 'Take proper rest'),
(4, 4, '2026-12-11', 'Cold and Cough', 'Drink warm water'),
(5, 5, '2026-12-12', 'Body Pain', 'Follow doctor instructions');


-- 3. CREATE PRESCRIPTION_DETAILS TABLE

CREATE TABLE IF NOT EXISTS Prescription_Details (
    prescription_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    prescription_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    frequency VARCHAR(100) NOT NULL,
    duration_days INT NOT NULL,
    quantity INT NOT NULL,
    instructions VARCHAR(255),

    FOREIGN KEY (prescription_id)
        REFERENCES Prescription(prescription_id),

    FOREIGN KEY (medicine_id)
        REFERENCES Medicine(medicine_id)
);


-- 4. INSERT PRESCRIPTION_DETAILS RECORDS

-- Exact 7 records from MySQL Workbench

INSERT INTO Prescription_Details
(prescription_detail_id, prescription_id, medicine_id,
 dosage, frequency, duration_days, quantity, instructions)
VALUES
(29, 1, 1, '1 Tablet', 'Twice a day', 5, 10, 'After food'),
(30, 1, 2, '1 Tablet', 'Once a day', 3, 3, 'After breakfast'),
(31, 2, 5, '1 Tablet', 'Once a day', 5, 5, 'At night'),
(32, 3, 1, '1 Tablet', 'Twice a day', 2, 4, 'After food'),
(33, 4, 4, '10ml', 'Twice a day', 5, 100, 'After food'),
(34, 4, 3, '1 Tablet', 'Once a day', 3, 3, 'As prescribed'),
(35, 5, 1, '1 Tablet', 'Twice a day', 3, 6, 'After food');


-- 5. COMPLETE PRESCRIPTION DETAILS USING JOIN

SELECT
    p.prescription_id,
    p.prescription_date,
    p.diagnosis,
    a.patient_id,
    pt.patient_name,
    a.doctor_id,
    pd.medicine_id,
    m.medicine_name,
    pd.dosage,
    pd.frequency,
    pd.duration_days,
    pd.quantity,
    pd.instructions
FROM Prescription p
JOIN Appointment a
    ON p.appointment_id = a.appointment_id
JOIN Patient pt
    ON a.patient_id = pt.patient_id
JOIN Prescription_Details pd
    ON p.prescription_id = pd.prescription_id
JOIN Medicine m
    ON pd.medicine_id = m.medicine_id;


-- 6. PATIENT-WISE PRESCRIPTION HISTORY

SELECT
    pt.patient_id,
    pt.patient_name,
    p.prescription_id,
    p.prescription_date,
    p.diagnosis
FROM Patient pt
JOIN Appointment a
    ON pt.patient_id = a.patient_id
JOIN Prescription p
    ON a.appointment_id = p.appointment_id
ORDER BY pt.patient_id;


-- 7. MEDICINE-WISE PRESCRIPTION COUNT

SELECT
    m.medicine_name,
    COUNT(pd.prescription_detail_id) AS prescription_count
FROM Medicine m
LEFT JOIN Prescription_Details pd
    ON m.medicine_id = pd.medicine_id
GROUP BY m.medicine_id, m.medicine_name;


-- 8. MOST PRESCRIBED MEDICINE

SELECT
    m.medicine_name,
    COUNT(pd.prescription_detail_id) AS times_prescribed
FROM Medicine m
JOIN Prescription_Details pd
    ON m.medicine_id = pd.medicine_id
GROUP BY m.medicine_id, m.medicine_name
ORDER BY times_prescribed DESC
LIMIT 1;


-- 9. DOCTOR-WISE PRESCRIPTION REPORT

SELECT
    a.doctor_id,
    COUNT(p.prescription_id) AS total_prescriptions
FROM Appointment a
JOIN Prescription p
    ON a.appointment_id = p.appointment_id
GROUP BY a.doctor_id;


-- 10. TOTAL MEDICINE QUANTITY PER PRESCRIPTION

SELECT
    prescription_id,
    SUM(quantity) AS total_medicine_quantity
FROM Prescription_Details
GROUP BY prescription_id;


-- 11. STORED PROCEDURE

DROP PROCEDURE IF EXISTS GetPrescriptionDetails;

DELIMITER //

CREATE PROCEDURE GetPrescriptionDetails(
    IN p_prescription_id INT
)
BEGIN
    SELECT
        p.prescription_id,
        p.prescription_date,
        p.diagnosis,
        m.medicine_name,
        pd.dosage,
        pd.frequency,
        pd.duration_days,
        pd.quantity,
        pd.instructions
    FROM Prescription p
    JOIN Prescription_Details pd
        ON p.prescription_id = pd.prescription_id
    JOIN Medicine m
        ON pd.medicine_id = m.medicine_id
    WHERE p.prescription_id = p_prescription_id;
END //

DELIMITER ;


-- 12. TEST STORED PROCEDURE

CALL GetPrescriptionDetails(1);
CALL GetPrescriptionDetails(4);


-- 13. FUNCTION: TOTAL MEDICINE QUANTITY

DROP FUNCTION IF EXISTS GetTotalMedicineQuantity;

DELIMITER //

CREATE FUNCTION GetTotalMedicineQuantity(
    p_prescription_id INT
)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total_qty INT;

    SELECT COALESCE(SUM(quantity), 0)
    INTO total_qty
    FROM Prescription_Details
    WHERE prescription_id = p_prescription_id;

    RETURN total_qty;
END //

DELIMITER ;


-- 14. TEST FUNCTION

SELECT GetTotalMedicineQuantity(1);
SELECT GetTotalMedicineQuantity(4);


-- 15. BEFORE INSERT TRIGGER

DROP TRIGGER IF EXISTS validate_prescription_details;

DELIMITER //

CREATE TRIGGER validate_prescription_details
BEFORE INSERT ON Prescription_Details
FOR EACH ROW
BEGIN
    IF NEW.duration_days <= 0 OR NEW.quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Duration and quantity must be greater than zero';
    END IF;
END //

DELIMITER ;


-- 16. BEFORE UPDATE TRIGGER

DROP TRIGGER IF EXISTS validate_prescription_update;

DELIMITER //

CREATE TRIGGER validate_prescription_update
BEFORE UPDATE ON Prescription_Details
FOR EACH ROW
BEGIN
    IF NEW.duration_days <= 0 OR NEW.quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Duration and quantity must be greater than zero';
    END IF;
END //

DELIMITER ;


-- 17. VERIFY PRESCRIPTION TABLES

SELECT * FROM Prescription;

SELECT * FROM Prescription_Details;


-- 18. VERIFY PROCEDURE

SHOW PROCEDURE STATUS
WHERE Db = DATABASE();


-- 19. VERIFY FUNCTION

SHOW FUNCTION STATUS
WHERE Db = DATABASE();


-- 20. VERIFY TRIGGERS

SHOW TRIGGERS;
