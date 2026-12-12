
USE lifelink;

CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(20) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100),
    address VARCHAR(255),
    CONSTRAINT chk_patient_age CHECK (age >= 0 AND age <= 120)
);

INSERT INTO Patient
(patient_name, age, gender, phone, email, address)
VALUES
('Aarav Sharma', 25, 'Male', '9876500001', 'aarav@gmail.com', 'Rajpura'),
('Priya Verma', 30, 'Female', '9876500002', 'priya@gmail.com', 'Patiala'),
('Rohan Singh', 45, 'Male', '9876500003', 'rohan@gmail.com', 'Chandigarh'),
('Simran Kaur', 22, 'Female', '9876500004', 'simran@gmail.com', 'Rajpura'),
('Ananya Gupta', 35, 'Female', '9876500005', 'ananya@gmail.com', 'Ambala');
