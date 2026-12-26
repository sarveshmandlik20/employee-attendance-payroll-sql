CREATE DATABASE IF NOT EXISTS employee_attendance_payroll_fresher;
USE employee_attendance_payroll_fresher;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    joining_date DATE NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(10) NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    UNIQUE (employee_id, attendance_date)
);

CREATE TABLE Salary_Payments (
    payment_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    salary_month DATE NOT NULL,
    payment_date DATE NOT NULL,
    salary_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    UNIQUE (employee_id, salary_month)
);

ALTER TABLE Employees ADD COLUMN job_title VARCHAR(50);

INSERT INTO Departments (department_id, department_name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Operations'),
(5, 'Admin');

INSERT INTO Employees
    (employee_id, employee_name, department_id, joining_date, job_title)
VALUES
(101, 'Amit Patil', 1, '2024-03-12', 'IT Associate'),
(102, 'Priya Sharma', 1, '2023-07-10', 'IT Analyst'),
(103, 'Rahul Joshi', 1, '2025-01-15', 'Support Associate'),
(104, 'Sneha Kulkarni', 1, '2024-09-02', 'IT Engineer'),
(105, 'Karan Shah', 1, '2023-11-20', 'IT Engineer'),
(106, 'Neha Desai', 1, '2025-06-09', 'IT Associate'),
(107, 'Riya More', 2, '2024-05-06', 'HR Executive'),
(108, 'Aditya Rao', 2, '2025-02-17', 'HR Associate'),
(109, 'Pooja Mehta', 3, '2023-08-07', 'Finance Analyst'),
(110, 'Vikram Singh', 3, '2024-12-09', 'Accountant'),
(111, 'Anjali Pawar', 4, '2024-04-22', 'Operations Executive'),
(112, 'Rohan Das', 4, '2025-11-10', 'Operations Associate');

INSERT INTO Attendance
    (attendance_id, employee_id, attendance_date, attendance_status)
VALUES
(1, 101, '2026-01-05', 'Present'),
(2, 101, '2026-01-06', 'Present'),
(3, 101, '2026-01-07', 'Absent'),
(4, 101, '2026-01-08', 'Present'),
(5, 101, '2026-01-09', 'Present'),
(6, 102, '2026-01-05', 'Present'),
(7, 102, '2026-01-06', 'Present'),
(8, 102, '2026-01-07', 'Present'),
(9, 102, '2026-01-08', 'Present'),
(10, 102, '2026-01-09', 'Present'),
(11, 103, '2026-01-05', 'Present'),
(12, 103, '2026-01-06', 'Absent'),
(13, 103, '2026-01-07', 'Present'),
(14, 103, '2026-01-08', 'Present'),
(15, 103, '2026-01-09', 'Absent'),
(16, 104, '2026-01-05', 'Present'),
(17, 104, '2026-01-06', 'Present'),
(18, 104, '2026-01-07', 'Present'),
(19, 104, '2026-01-08', 'Present'),
(20, 104, '2026-01-09', 'Present'),
(21, 105, '2026-01-05', 'Present'),
(22, 105, '2026-01-06', 'Present'),
(23, 105, '2026-01-07', 'Present'),
(24, 105, '2026-01-08', 'Absent'),
(25, 105, '2026-01-09', 'Present'),
(26, 106, '2026-01-05', 'Present'),
(27, 106, '2026-01-06', 'Present'),
(28, 106, '2026-01-07', 'Present'),
(29, 106, '2026-01-08', 'Present'),
(30, 106, '2026-01-09', 'Present'),
(31, 107, '2026-01-05', 'Absent'),
(32, 107, '2026-01-06', 'Present'),
(33, 107, '2026-01-07', 'Present'),
(34, 107, '2026-01-08', 'Present'),
(35, 107, '2026-01-09', 'Present'),
(36, 108, '2026-01-05', 'Present'),
(37, 108, '2026-01-06', 'Present'),
(38, 108, '2026-01-07', 'Present'),
(39, 108, '2026-01-08', 'Present'),
(40, 108, '2026-01-09', 'Present'),
(41, 109, '2026-01-05', 'Present'),
(42, 109, '2026-01-06', 'Present'),
(43, 109, '2026-01-07', 'Absent'),
(44, 109, '2026-01-08', 'Present'),
(45, 109, '2026-01-09', 'Present'),
(46, 110, '2026-01-05', 'Present'),
(47, 110, '2026-01-06', 'Present'),
(48, 110, '2026-01-07', 'Present'),
(49, 110, '2026-01-08', 'Present'),
(50, 110, '2026-01-09', 'Present'),
(51, 111, '2026-01-05', 'Present'),
(52, 111, '2026-01-06', 'Absent'),
(53, 111, '2026-01-07', 'Present'),
(54, 111, '2026-01-08', 'Present'),
(55, 111, '2026-01-09', 'Present');

INSERT INTO Salary_Payments
    (payment_id, employee_id, salary_month, payment_date, salary_amount)
VALUES
(1, 101, '2026-01-01', '2026-01-31', 35000.00),
(2, 102, '2026-01-01', '2026-01-31', 48000.00),
(3, 103, '2026-01-01', '2026-01-31', 32000.00),
(4, 104, '2026-01-01', '2026-01-31', 42000.00),
(5, 105, '2026-01-01', '2026-01-31', 50000.00),
(6, 106, '2026-01-01', '2026-01-31', 34000.00),
(7, 107, '2026-01-01', '2026-01-31', 38000.00),
(8, 108, '2026-01-01', '2026-01-31', 30000.00),
(9, 109, '2026-01-01', '2026-01-31', 46000.00),
(10, 110, '2026-01-01', '2026-01-31', 39000.00),
(11, 111, '2026-01-01', '2026-01-31', 36000.00),
(12, 112, '2026-01-01', '2026-01-31', 28000.00),
(13, 101, '2026-02-01', '2026-02-28', 35000.00),
(14, 102, '2026-02-01', '2026-02-28', 49000.00),
(15, 103, '2026-02-01', '2026-02-28', 32000.00),
(16, 104, '2026-02-01', '2026-02-28', 42000.00),
(17, 105, '2026-02-01', '2026-02-28', 50000.00),
(18, 106, '2026-02-01', '2026-02-28', 34000.00),
(19, 107, '2026-02-01', '2026-02-28', 38000.00),
(20, 108, '2026-02-01', '2026-02-28', 30000.00),
(21, 109, '2026-02-01', '2026-02-28', 47000.00),
(22, 110, '2026-02-01', '2026-02-28', 39000.00),
(23, 111, '2026-02-01', '2026-02-28', 36000.00),
(24, 112, '2026-02-01', '2026-02-28', 28000.00);

INSERT INTO Employees
    (employee_id, employee_name, department_id, joining_date, job_title)
VALUES (999, 'Practice Employee', 5, '2026-01-01', 'Trainee');

UPDATE Employees
SET job_title = 'Junior Associate'
WHERE employee_id = 999;

DELETE FROM Employees
WHERE employee_id = 999;

-- Q1. Display all employee details.
SELECT employee_id, employee_name, department_id, joining_date, job_title
FROM Employees
ORDER BY employee_id;

-- Q2. Find employees working in the IT department.
SELECT e.employee_id, e.employee_name, e.job_title
FROM Employees AS e
INNER JOIN Departments AS d
    ON e.department_id = d.department_id
WHERE d.department_name = 'IT'
ORDER BY e.employee_id;

-- Q3. Display employee information with department names.
SELECT e.employee_id, e.employee_name, d.department_name, e.job_title
FROM Employees AS e
INNER JOIN Departments AS d
    ON e.department_id = d.department_id
ORDER BY e.employee_id;

-- Q4. Count employees in each department, including empty departments.
SELECT d.department_id, d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM Departments AS d
LEFT JOIN Employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC, d.department_id;

-- Q5. Calculate the department-wise average salary paid in January 2026.
SELECT d.department_id, d.department_name,
       ROUND(AVG(s.salary_amount), 2) AS average_salary
FROM Departments AS d
INNER JOIN Employees AS e
    ON d.department_id = e.department_id
INNER JOIN Salary_Payments AS s
    ON e.employee_id = s.employee_id
WHERE s.salary_month = '2026-01-01'
GROUP BY d.department_id, d.department_name
ORDER BY average_salary DESC, d.department_id;

-- Q6. Find the highest and lowest salary payments in January 2026.
SELECT MAX(salary_amount) AS highest_salary,
       MIN(salary_amount) AS lowest_salary
FROM Salary_Payments
WHERE salary_month = '2026-01-01';

-- Q7. Calculate the total salary amount paid in January 2026.
SELECT SUM(salary_amount) AS total_salary_paid
FROM Salary_Payments
WHERE salary_month = '2026-01-01';

-- Q8. Count recorded present and absent days for each employee.
SELECT e.employee_id, e.employee_name,
       COUNT(a.attendance_id) AS recorded_days,
       SUM(CASE WHEN a.attendance_status = 'Present' THEN 1 ELSE 0 END) AS present_days,
       SUM(CASE WHEN a.attendance_status = 'Absent' THEN 1 ELSE 0 END) AS absent_days
FROM Employees AS e
LEFT JOIN Attendance AS a
    ON e.employee_id = a.employee_id
    AND a.attendance_date BETWEEN '2026-01-05' AND '2026-01-09'
GROUP BY e.employee_id, e.employee_name
ORDER BY e.employee_id;

-- Q9. Find employees without any attendance records.
SELECT e.employee_id, e.employee_name
FROM Employees AS e
LEFT JOIN Attendance AS a
    ON e.employee_id = a.employee_id
WHERE a.attendance_id IS NULL
ORDER BY e.employee_id;

-- Q10. Find departments having more than five employees.
SELECT d.department_id, d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM Departments AS d
INNER JOIN Employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 5
ORDER BY employee_count DESC, d.department_id;

-- Q11. Find employees earning more than the overall average January salary.
SELECT e.employee_id, e.employee_name, s.salary_amount
FROM Employees AS e
INNER JOIN Salary_Payments AS s
    ON e.employee_id = s.employee_id
WHERE s.salary_month = '2026-01-01'
    AND s.salary_amount > (
        SELECT AVG(salary_amount)
        FROM Salary_Payments
        WHERE salary_month = '2026-01-01'
    )
ORDER BY s.salary_amount DESC, e.employee_id;

-- Q12. Find employees receiving the highest January salary (including ties).
SELECT e.employee_id, e.employee_name, s.salary_amount
FROM Employees AS e
INNER JOIN Salary_Payments AS s
    ON e.employee_id = s.employee_id
WHERE s.salary_month = '2026-01-01'
    AND s.salary_amount = (
        SELECT MAX(salary_amount)
        FROM Salary_Payments
        WHERE salary_month = '2026-01-01'
    )
ORDER BY e.employee_id;

-- Q13. Find employees with at least one recorded absence in the sample week.
SELECT employee_id, employee_name
FROM Employees
WHERE employee_id IN (
    SELECT employee_id
    FROM Attendance
    WHERE attendance_status = 'Absent'
        AND attendance_date BETWEEN '2026-01-05' AND '2026-01-09'
)
ORDER BY employee_id;

-- Which attendance status values are recorded?
SELECT DISTINCT attendance_status
FROM Attendance
ORDER BY attendance_status;
