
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
