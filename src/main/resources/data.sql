-- 1) app_user
INSERT INTO app_user (username, password, provider_id, provider_type)
VALUES
    ('admin1', 'admin123', NULL, 'EMAIL'),
    ('patient1', 'pass123', NULL, 'EMAIL'),
    ('patient2', 'pass123', NULL, 'EMAIL'),
    ('doctor1', 'pass123', NULL, 'EMAIL'),
    ('doctor2', 'pass123', NULL, 'EMAIL'),
    ('doctor3', 'pass123', NULL, 'EMAIL');

-- 2) user_roles
INSERT INTO user_roles (user_id, roles)
VALUES
    (1, 'ADMIN'),
    (2, 'PATIENT'),
    (3, 'PATIENT'),
    (4, 'DOCTOR'),
    (5, 'DOCTOR'),
    (6, 'DOCTOR');

-- 3) insurance
INSERT INTO insurance (policy_number, provider, valid_until, created_at)
VALUES
    ('POL-1001', 'Star Health', '2028-12-31', CURRENT_TIMESTAMP),
    ('POL-1002', 'Max Bupa', '2029-06-30', CURRENT_TIMESTAMP),
    ('POL-1003', 'Apollo Munich', '2027-11-15', CURRENT_TIMESTAMP);

-- 4) patient
INSERT INTO patient (user_id, name, birth_date, email, gender, blood_group, patient_insurance_id, created_at)
VALUES
    (2, 'Aarav Sharma', '1990-05-10', 'aarav.sharma@example.com', 'MALE', 'O_POSITIVE', 1, CURRENT_TIMESTAMP),
    (3, 'Diya Patel', '1995-08-20', 'diya.patel@example.com', 'FEMALE', 'A_POSITIVE', 2, CURRENT_TIMESTAMP);

-- 5) doctor
INSERT INTO doctor (user_id, name, specialization, email)
VALUES
    (4, 'Dr. Rakesh Mehta', 'Cardiology', 'rakesh.mehta@example.com'),
    (5, 'Dr. Sneha Kapoor', 'Dermatology', 'sneha.kapoor@example.com'),
    (6, 'Dr. Arjun Nair', 'Orthopedics', 'arjun.nair@example.com');

-- 6) department
INSERT INTO department (name, head_doctor_user_id)
VALUES
    ('Cardiology', 4),
    ('Dermatology', 5);

-- 7) my_dpt_doctors
INSERT INTO my_dpt_doctors (dpt_id, doctor_id)
VALUES
    (1, 4),
    (1, 6),
    (2, 5);

-- 8) appointment
INSERT INTO appointment (appointment_time, reason, patient_id, doctor_user_id)
VALUES
    ('2025-07-01 10:30:00', 'General Checkup', 2, 4),
    ('2025-07-02 11:00:00', 'Skin Rash', 2, 5),
    ('2025-07-03 09:45:00', 'Knee Pain', 3, 6),
    ('2025-07-04 14:00:00', 'Follow-up Visit', 2, 4),
    ('2025-07-05 16:15:00', 'Consultation', 2, 4),
    ('2025-07-06 08:30:00', 'Allergy Treatment', 3, 5);