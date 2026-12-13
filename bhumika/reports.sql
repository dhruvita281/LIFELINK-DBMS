
USE lifelink;

-- CREATE VIEW: Emergency Request Report
CREATE OR REPLACE VIEW Emergency_Request_Report AS
SELECT
    E.request_id,
    P.patient_name,
    H.hospital_name,
    E.request_date,
    E.description,
    E.priority,
    E.status
FROM Emergency_Request E
JOIN Patient P
    ON E.patient_id = P.patient_id
JOIN Hospital H
    ON E.hospital_id = H.hospital_id;


-- REPORT 1: All Emergency Requests
SELECT *
FROM Emergency_Request;


-- REPORT 2: Emergency Requests with Patient and Hospital Names
SELECT
    E.request_id,
    P.patient_name,
    H.hospital_name,
    E.request_date,
    E.description,
    E.priority,
    E.status
FROM Emergency_Request E
JOIN Patient P
    ON E.patient_id = P.patient_id
JOIN Hospital H
    ON E.hospital_id = H.hospital_id;


-- REPORT 3: Pending Emergency Requests
SELECT *
FROM Emergency_Request_Report
WHERE status = 'Pending';


-- REPORT 4: High Priority Emergency Requests
SELECT *
FROM Emergency_Request_Report
WHERE priority = 'High';


-- REPORT 5: Hospital-wise Request Count
SELECT
    H.hospital_name,
    COUNT(E.request_id) AS total_requests
FROM Hospital H
LEFT JOIN Emergency_Request E
    ON H.hospital_id = E.hospital_id
GROUP BY H.hospital_id, H.hospital_name;


-- REPORT 6: Status-wise Request Count
SELECT
    status,
    COUNT(*) AS total_requests
FROM Emergency_Request
GROUP BY status;


-- REPORT 7: Patient-wise Request History
SELECT
    P.patient_name,
    E.request_id,
    E.request_date,
    E.description,
    E.priority,
    E.status
FROM Patient P
JOIN Emergency_Request E
    ON P.patient_id = E.patient_id
ORDER BY P.patient_name, E.request_date DESC;


-- REPORT 8: Total Emergency Requests
SELECT
    COUNT(*) AS total_emergency_requests
FROM Emergency_Request;


-- STORED PROCEDURE: Get Requests by Status
DELIMITER $$

CREATE PROCEDURE Get_Requests_By_Status(IN p_status VARCHAR(30))
BEGIN
    SELECT *
    FROM Emergency_Request
    WHERE status = p_status
    ORDER BY request_date DESC;
END $$

DELIMITER ;


-- TEST STORED PROCEDURE
CALL Get_Requests_By_Status('Pending');
