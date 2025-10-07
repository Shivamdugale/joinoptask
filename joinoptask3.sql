CREATE DATABASE joinoptask3

CREATE TABLE hospital (
    hospital_id INT PRIMARY KEY,
    hospital_name VARCHAR(100),
    location VARCHAR(100)
);
INSERT INTO hospital (hospital_id, hospital_name, location) VALUES
(1, 'City Hospital', 'New York'),
(2, 'Green Valley Clinic', 'Los Angeles'),
(3, 'Sunrise Medical Center', 'Chicago');;
SELECT * FROM hospital;

CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialty VARCHAR(100),
    hospital_id INT,
    FOREIGN KEY (hospital_id) REFERENCES hospital(hospital_id)
);
INSERT INTO doctor (doctor_id, doctor_name, specialty, hospital_id) VALUES
(1, 'Dr. Alice Smith', 'Cardiology', 1),
(2, 'Dr. Bob Johnson', 'Neurology', 2),
(3, 'Dr. Carol Williams', 'Pediatrics', 3);;

SELECT * FROM doctor;

CREATE TABLE patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    ailment VARCHAR(100),
    doctor_id INT,
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

INSERT INTO patient (patient_id, patient_name, ailment, doctor_id) VALUES
(1, 'John Doe', 'Heart Disease', 1),
(2, 'Jane Smith', 'Migraine', 2),
(3, 'Mike Brown', 'Flu', 3),
(4, 'Emily Davis', 'Asthma', 1);;

SELECT * FROM patient;

-- example 19
SELECT * FROM hospital h
LEFT JOIN doctor d ON h.hospital_id = d.hospital_id
WHERE h.location = 'New York';

-- example 20
SELECT * FROM doctor d
RIGHT JOIN patient p ON d.doctor_id = p.doctor_id
WHERE d.specialty = 'Cardiology';

-- example 21
SELECT * FROM hospital h
FULL JOIN patient p ON h.hospital_id = (SELECT hospital_id FROM doctor WHERE doctor_id = p.doctor_id)
WHERE h.hospital_name IS NULL OR p.ailment = 'Flu';

-- example 22
SELECT * FROM doctor d
LEFT JOIN patient p ON d.doctor_id = p.doctor_id
WHERE d.specialty = 'Pediatrics';

-- example 23
SELECT * FROM hospital h
RIGHT JOIN doctor d ON h.hospital_id = d.hospital_id
WHERE d.doctor_name LIKE 'Dr.%';

-- example 24
SELECT * FROM hospital h
FULL JOIN doctor d ON h.hospital_id = d.hospital_id
WHERE h.location = 'Los Angeles' OR d.specialty = 'Neurology';

-- example 25
SELECT h.hospital_name, d.doctor_name
FROM hospital h
LEFT JOIN doctor d ON h.hospital_id = d.hospital_id
WHERE h.location = 'Chicago';
