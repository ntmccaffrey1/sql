DROP DATABASE IF EXISTS medical_center;

CREATE DATABASE medical_center;

\c medical_center

-- Doctors
CREATE TABLE doctors (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    title VARCHAR(100)
);

-- Patients
CREATE TABLE patients (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    phone VARCHAR(50),
    email VARCHAR(150)
);

-- Appointments
CREATE TABLE appointments (
    id SERIAL PRIMARY KEY,
    doctor_id INT NOT NULL REFERENCES doctors(id) ON DELETE RESTRICT,
    patient_id INT NOT NULL REFERENCES patients(id) ON DELETE RESTRICT,
    notes TEXT
);

-- Diseases
CREATE TABLE diseases (
    id SERIAL PRIMARY KEY,
    disease_name VARCHAR(200) NOT NULL
);

-- Diagnoses
CREATE TABLE diagnoses (
    id SERIAL PRIMARY KEY,
    appointment_id INT NOT NULL REFERENCES appointments(id) ON DELETE CASCADE,
    disease_id INT NOT NULL REFERENCES diseases(id) ON DELETE RESTRICT,
    notes TEXT
);

-- Doctors
INSERT INTO doctors (first_name, last_name, title) VALUES
('Alice', 'Walker', 'Cardiologist'),
('Brian', 'Smith', 'Dermatologist'),
('Carla', 'Nguyen', 'General Practitioner');

-- Patients
INSERT INTO patients (first_name, last_name, date_of_birth, phone, email) VALUES
('David', 'Johnson', '1985-03-12', '555-111-2222', 'david.j@example.com'),
('Ella', 'Martinez', '1990-07-24', '555-333-4444', 'ella.m@example.com'),
('Frank', 'Bennett', '1978-11-02', '555-555-6666', 'frank.b@example.com');

-- Appointments
INSERT INTO appointments (doctor_id, patient_id, notes) VALUES
(1, 1, 'Routine heart check-up.'),
(2, 2, 'Skin rash diagnosis.'),
(3, 3, 'Annual physical.'),
(1, 2, 'Follow-up appointment for chest pain.');

-- Diseases
INSERT INTO diseases (disease_name) VALUES
('Hypertension'),
('Eczema'),
('Type 2 Diabetes'),
('Seasonal Allergies');

-- Diagnoses
INSERT INTO diagnoses (appointment_id, disease_id, notes) VALUES
(1, 1, 'Mild case, monitor blood pressure.'),
(2, 2, 'Prescribed topical cream.'),
(3, 4, 'Recommended over-the-counter antihistamines.'),
(4, 1, 'Blood pressure elevated, continue medication.');