
USE lifelink;

CREATE TABLE IF NOT EXISTS Hospital (
    hospital_id INT AUTO_INCREMENT PRIMARY KEY,
    hospital_name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- Insert sample hospitals only if their phone numbers do not exist

INSERT INTO Hospital
(hospital_name, address, phone, email)
SELECT 'City Care Hospital', 'Patiala, Punjab',
       '9876501001', 'citycare@gmail.com'
WHERE NOT EXISTS (
    SELECT 1 FROM Hospital WHERE phone = '9876501001'
);

INSERT INTO Hospital
(hospital_name, address, phone, email)
SELECT 'LifeLine Medical Centre', 'Rajpura, Punjab',
       '9876501002', 'lifeline@gmail.com'
WHERE NOT EXISTS (
    SELECT 1 FROM Hospital WHERE phone = '9876501002'
);

INSERT INTO Hospital
(hospital_name, address, phone, email)
SELECT 'Apex Multispeciality Hospital', 'Chandigarh',
       '9876501003', 'apex@gmail.com'
WHERE NOT EXISTS (
    SELECT 1 FROM Hospital WHERE phone = '9876501003'
);

-- Verify Hospital records
SELECT * FROM Hospital;