DROP DATABASE  ClinicDB;
CREATE DATABASE ClinicDB;
USE ClinicDB;

-- BẢNG Patients
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);

-- BẢNG Doctors
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(50),
    salary DECIMAL(10,2)
);

-- BẢNG Appointments
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    diagnosis VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Patients (patient_name, age, gender, phone) VALUES
('Nguyen Van An', 25, 'Nam', '0901111111'),
('Tran Thi Binh', 30, 'Nu', '0902222222'),
('Le Van Cuong', 45, 'Nam', '0903333333'),
('Pham Thi Dung', 28, 'Nu', '0904444444'),
('Hoang Van Em', 60, 'Nam', '0905555555'),
('Do Thi Hoa', 55, 'Nu', '0906666666'),
('Vu Van Giang', 18, 'Nam', '0907777777'),
('Bui Thi Hang', 22, 'Nu', '0908888888'),
('Ngo Van Hung', 35, 'Nam', '0909999999'),
('Trinh Thi Khoi', 40, 'Nu', '0910000000');

INSERT INTO Doctors (doctor_name, specialization, salary) VALUES
('Dr. Le Minh', 'Noi khoa', 20000000),
('Dr. Pham Huong', 'Nhi khoa', 18000000),
('Dr. Tran Duc', 'Ngoai khoa', 25000000),
('Dr. Nguyen Lan', 'Da lieu', 15000000),
('Dr. Hoang Tuan', 'Tim mach', 30000000),
('Dr. Vu Mai', 'Than kinh', 28000000),
('Dr. Do Hung', 'Noi khoa', 19000000),
('Dr. Bui Thao', 'Nhi khoa', 17000000),
('Dr. Ngo Kien', 'Rang Ham Mat', 22000000),
('Dr. Trinh Ly', 'Mat', 16000000);

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, diagnosis) VALUES
(1, 1, '2024-01-10 08:30:00', 'Dau da day'),
(2, 2, '2024-01-11 09:00:00', 'Sot virus'),
(3, 3, '2024-01-12 10:15:00', 'Gay xuong tay'),
(4, 4, '2024-01-13 14:00:00', 'Di ung da'),
(5, 5, '2024-01-14 15:30:00', 'Tang huyet ap'),
(6, 6, '2024-01-15 08:00:00', 'Dau dau man tinh'),
(7, 7, '2024-01-16 11:00:00', 'Viem hong'),
(8, 8, '2024-01-17 13:45:00', 'Ho khan'),
(9, 9, '2024-01-18 16:00:00', 'Sau rang'),
(10, 10, '2023-12-20 09:30:00', 'Can thi');
SET SQL_SAFE_UPDATES = 0;

-- CẬP NHẬT CHUYÊN KHOA BÁC SĨ LÊ MINH
UPDATE Doctors
SET specialization = 'Noi tiet'
WHERE doctor_name = 'Dr. Le Minh';

-- CẬP NHẬT CHUẨN ĐOÁN BỆNH NHÂN ID = 1
UPDATE Appointments
SET diagnosis = 'Viem loet da day'
WHERE patient_id = 1;

-- XÓA LỊCH KHÁN NĂM 2023
DELETE FROM Appointments
WHERE YEAR(appointment_date) = 2023;

-- XÓA BÁC SĨ TRINH LY
DELETE FROM Doctors
WHERE doctor_name = 'Dr. Trinh Ly';

-- 5.1 BÁC SĨ CHUYÊN KHOA NỘI KHOA
SELECT * FROM Doctors
WHERE specialization = 'Noi khoa';

-- 5.2 NAM TRÊN 30 TUỔI
SELECT * FROM Patients
WHERE gender = 'Nam' AND age > 30;

-- 5.3 BÁC SĨ CÓ TÊN CHỨA 'HUNG'
SELECT * FROM Doctors
WHERE doctor_name LIKE '%Hung%';

-- 5.4 SẮP XẾP BỆNH NHÂN THEO TUỔI GIẢM DẦN
SELECT * FROM Patients
ORDER BY age DESC;

-- 5.5 3 lÍCH KHÁM MỚI NHẤT
SELECT * FROM Appointments
ORDER BY appointment_date DESC
LIMIT 3;

-- 6.1 DANH SÁCH: BỆNH NHÂN_BÁC SĨ_NGÀY KHÁM_CHUẨN ĐOÁN
SELECT p.patient_name, d.doctor_name, a.appointment_date, a.diagnosis
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;

-- 6.2 TÊN BỆNH NHÂN VÀ CHUYÊN KHOA BÁC SĨ ĐÃ KHÁM
SELECT p.patient_name, d.specialization
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;

-- 6.3 LỊCH KHÁM THÁNG 01/2024
SELECT d.doctor_name, a.diagnosis
FROM Appointments a
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE MONTH(a.appointment_date) = 1 AND YEAR(a.appointment_date) = 2024;

-- 6.4 BỆNH NHÂN KHÁM CHUYÊN KHOA NHI KHOA
SELECT DISTINCT p.patient_name
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE d.specialization = 'Nhi khoa';

-- 7.1 THỐNG KÊ BÁC SĨ THEO CHUYÊN KHOA
SELECT specialization, COUNT(*) AS so_bac_si
FROM Doctors
GROUP BY specialization;

-- 7.2 LƯƠNG TRUNG BÌNH BÁC SĨ
SELECT AVG(salary) AS luong_trung_binh
FROM Doctors;

-- 7.3 CHUYÊN KHOA CÓ TỪ 2 BÁC SĨ TRỞ LÊN
SELECT specialization
FROM Doctors
GROUP BY specialization
HAVING COUNT(*) >= 2;

-- 8.1 BÁC SĨ CÓ LƯƠNG CAO NHẤT
SELECT doctor_name, salary
FROM Doctors
WHERE salary = (SELECT MAX(salary) FROM Doctors);

-- 8.2 BỆNH NHÂN ĐĂNG KÍ NHIỀU LẦN KHÁM NHẤT
SELECT p.patient_name, COUNT(*) AS so_lan_kham
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
GROUP BY a.patient_id
HAVING COUNT(*) = (
    SELECT MAX(k.so_lan)
    FROM (SELECT COUNT(*) AS so_lan FROM Appointments GROUP BY patient_id) k
);
