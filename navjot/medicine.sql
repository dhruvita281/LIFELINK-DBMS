
-- ==========================================
-- LIFELINK PROJECT
-- MODULE: MEDICINE MANAGEMENT
-- ==========================================

-- 1. CREATE MEDICINE TABLE

CREATE TABLE IF NOT EXISTS Medicine (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(100) NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    strength VARCHAR(50) NOT NULL,
    dosage_form VARCHAR(30) NOT NULL
);


-- 2. INSERT MEDICINE RECORDS

-- These records are already present in your database.
-- Do not execute this INSERT again in the existing database.

INSERT INTO Medicine
(medicine_name, manufacturer, strength, dosage_form)
VALUES
('Paracetamol', 'Cipla', '500 mg', 'Tablet'),
('Crocin', 'GSK', '650 mg', 'Tablet'),
('Azithromycin', 'Sun Pharma', '500 mg', 'Tablet'),
('Cough Syrup', 'Dabur', '100 ml', 'Syrup'),
('Cetirizine', 'Cipla', '10 mg', 'Tablet');


-- 3. DISPLAY ALL MEDICINES

SELECT * FROM Medicine;


-- 4. SEARCH MEDICINE BY NAME

SELECT *
FROM Medicine
WHERE medicine_name = 'Paracetamol';


-- 5. COUNT TOTAL MEDICINES

SELECT COUNT(*) AS total_medicines
FROM Medicine;


-- 6. DISPLAY MEDICINES BY DOSAGE FORM

SELECT *
FROM Medicine
WHERE dosage_form = 'Tablet';


-- 7. DISPLAY MEDICINES IN ALPHABETICAL ORDER

SELECT *
FROM Medicine
ORDER BY medicine_name;


-- 8. SEARCH MEDICINES BY MANUFACTURER

SELECT *
FROM Medicine
WHERE manufacturer = 'Cipla';


-- 9. DISPLAY MEDICINE NAMES AND STRENGTH

SELECT medicine_name, strength
FROM Medicine;


-- 10. DISPLAY DISTINCT DOSAGE FORMS

SELECT DISTINCT dosage_form
FROM Medicine;


-- 11. MEDICINE-WISE PRESCRIPTION COUNT

SELECT
    m.medicine_id,
    m.medicine_name,
    COUNT(pd.prescription_detail_id) AS prescription_count
FROM Medicine m
LEFT JOIN Prescription_Details pd
    ON m.medicine_id = pd.medicine_id
GROUP BY m.medicine_id, m.medicine_name;
