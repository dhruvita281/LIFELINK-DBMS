USE lifelink;

CREATE TABLE Emergency_Request (
    request_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,
    hospital_id INT NOT NULL,

    request_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    description VARCHAR(500) NOT NULL,

    priority VARCHAR(20) NOT NULL,

    status VARCHAR(30) NOT NULL DEFAULT 'Pending',

    CONSTRAINT fk_request_patient
    FOREIGN KEY (patient_id)
    REFERENCES Patient(patient_id),

    CONSTRAINT fk_request_hospital
    FOREIGN KEY (hospital_id)
    REFERENCES Hospital(hospital_id),

    CONSTRAINT chk_request_priority
    CHECK (priority IN ('Low', 'Medium', 'High')),

    CONSTRAINT chk_request_status
    CHECK (status IN ('Pending', 'In Progress', 'Resolved'))
);

INSERT INTO Emergency_Request
(patient_id, hospital_id, request_date, description, priority, status)
VALUES
(1, 1, '2026-12-10 09:30:00',
'Patient experiencing severe chest pain', 'High', 'Pending'),

(2, 2, '2026-12-10 10:15:00',
'Patient requires urgent medical assistance', 'High', 'In Progress'),

(3, 3, '2026-12-11 11:00:00',
'Patient involved in a road accident', 'High', 'Resolved'),

(4, 1, '2026-12-11 12:30:00',
'Patient suffering from high fever', 'Medium', 'Pending'),

(5, 2, '2026-12-12 08:45:00',
'Patient requires immediate blood assistance', 'High', 'In Progress'),

(1, 3, '2026-12-12 14:00:00',
'Patient needs a routine medical checkup', 'Low', 'Resolved'),

(2, 1, '2026-12-12 16:20:00',
'Patient experiencing breathing difficulties', 'High', 'Pending'),

(3, 2, '2026-12-13 09:00:00',
'Patient requires medical consultation', 'Medium', 'Pending');