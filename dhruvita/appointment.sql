
USE lifelink;

CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',

    CONSTRAINT fk_appointment_patient
    FOREIGN KEY (patient_id)
    REFERENCES Patient(patient_id),

    CONSTRAINT chk_appointment_status
    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

INSERT INTO Appointment
(patient_id, doctor_id, appointment_date, appointment_time, status)
VALUES
(1, 1, '2026-12-10', '10:00:00', 'Scheduled'),
(2, 2, '2026-12-10', '11:30:00', 'Scheduled'),
(3, 1, '2026-12-11', '12:00:00', 'Completed'),
(4, 3, '2026-12-11', '14:00:00', 'Scheduled'),
(5, 2, '2026-12-12', '09:30:00', 'Cancelled');

SELECT * FROM Appointment;

-- Add cancellation reason to appointments
ALTER TABLE Appointment
ADD COLUMN cancellation_reason VARCHAR(255);

-- Create appointment cancellation history
CREATE TABLE Appointment_Cancellation_History (
    cancellation_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    cancellation_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    cancellation_reason VARCHAR(255),

    CONSTRAINT fk_cancellation_appointment
    FOREIGN KEY (appointment_id)
    REFERENCES Appointment(appointment_id)
);

-- Patient Appointment History using INNER JOIN

SELECT
    Patient.patient_id,
    Patient.patient_name,
    Appointment.appointment_id,
    Appointment.doctor_id,
    Appointment.appointment_date,
    Appointment.appointment_time,
    Appointment.status
FROM Patient
INNER JOIN Appointment
ON Patient.patient_id = Appointment.patient_id;


-- Appointment Summary View

CREATE or replace VIEW Appointment_Summary AS
SELECT
    status,
    COUNT(*) AS total_appointments
FROM Appointment
GROUP BY status;

use lifelink;
ALTER TABLE Appointment
ADD CONSTRAINT fk_appointment_doctor
FOREIGN KEY (doctor_id)
REFERENCES Doctor(doctor_id);