
USE lifelink;

CREATE TABLE IF NOT EXISTS Doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    hospital_id INT NOT NULL,

    CONSTRAINT fk_doctor_hospital
    FOREIGN KEY (hospital_id)
    REFERENCES Hospital(hospital_id)
);

-- Insert sample doctors only if their phone numbers do not exist

INSERT INTO Doctor
(doctor_name, specialization, phone, email, hospital_id)
SELECT 'Dr. Arjun Mehta', 'Cardiology', '9876511001',
       'arjun.mehta@gmail.com', 1
WHERE NOT EXISTS (
    SELECT 1 FROM Doctor WHERE phone = '9876511001'
);

INSERT INTO Doctor
(doctor_name, specialization, phone, email, hospital_id)
SELECT 'Dr. Neha Sharma', 'Dermatology', '9876511002',
       'neha.sharma@gmail.com', 1
WHERE NOT EXISTS (
    SELECT 1 FROM Doctor WHERE phone = '9876511002'
);

INSERT INTO Doctor
(doctor_name, specialization, phone, email, hospital_id)
SELECT 'Dr. Kabir Singh', 'Neurology', '9876511003',
       'kabir.singh@gmail.com', 2
WHERE NOT EXISTS (
    SELECT 1 FROM Doctor WHERE phone = '9876511003'
);

INSERT INTO Doctor
(doctor_name, specialization, phone, email, hospital_id)
SELECT 'Dr. Simran Kaur', 'Pediatrics', '9876511004',
       'simran.kaur@gmail.com', 2
WHERE NOT EXISTS (
    SELECT 1 FROM Doctor WHERE phone = '9876511004'
);

INSERT INTO Doctor
(doctor_name, specialization, phone, email, hospital_id)
SELECT 'Dr. Aditi Verma', 'Orthopedics', '9876511005',
       'aditi.verma@gmail.com', 3
WHERE NOT EXISTS (
    SELECT 1 FROM Doctor WHERE phone = '9876511005'
);

INSERT INTO Doctor
(doctor_name, specialization, phone, email, hospital_id)
SELECT 'Dr. Rahul Kapoor', 'General Medicine', '9876511006',
       'rahul.kapoor@gmail.com', 3
WHERE NOT EXISTS (
    SELECT 1 FROM Doctor WHERE phone = '9876511006'
);
