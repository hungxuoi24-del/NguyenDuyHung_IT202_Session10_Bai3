CREATE DATABASE session10_bai3;
USE session10_bai3;

CREATE TABLE Departments (
	Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Patients (
	Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    patient_Name VARCHAR(100),
    Phone CHAR(10) NOT NULL, 
    Age INT CHECK (age > 0) NOT NULL
);

CREATE TABLE Invoices(
	Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Departments
VALUES 
(1, 'Nội'),
(2, 'Ngoại');

INSERT INTO Patients(Patient_Name, Phone, Age)
VALUES
('Nguyễn Văn A', '0901112233', 18),
('Trần Thị B', '0902223344', 20),
('Lê Thị C', '0903334455', 22);

INSERT INTO Invoices
VALUES
(101, 1, 1, 500),
(102, 2, 1, 300),
(103, 3, 2, 1000);

CREATE VIEW Department_Revenue_View AS
SELECT d.Dept_Name, COUNT(DISTINCT p.Patient_id) AS total_Patients,  SUM(i.Amount) AS total_Revenue
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
LEFT JOIN Patients p ON i.Patient_ID = p.Patient_ID
GROUP BY d.Dept_Name;

SELECT * 
FROM Department_Revenue_View;

-- GIẢ LẬP HÀNH VI CỦA KẾ TOÁN
UPDATE Department_Revenue_View
SET total_Revenue = 9999
WHERE Dept_Name = 'Nội'
