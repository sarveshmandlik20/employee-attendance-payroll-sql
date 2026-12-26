# Employee Attendance & Payroll Analysis

A MySQL portfolio project that uses synthetic HR data to answer questions about headcount, attendance, and payroll.

## Data model

| Table | Contents |
| --- | --- |
| Departments | 5 departments |
| Employees | 12 employees assigned to departments |
| Attendance | 55 daily records for a sample workweek |
| Salary_Payments | 24 payments across January and February 2026 |

Primary and foreign keys link the four tables. The script includes 13 numbered business queries and an additional attendance-status check. It uses joins, aggregates, CASE expressions, and basic subqueries.

## Run locally

1. Open `employee_attendance_payroll.sql` in MySQL Workbench.
2. Connect to a development MySQL instance where you can create a database.
3. Execute the full script against a fresh database named `employee_attendance_payroll_fresher`. The script creates it if it doesn't exist. Don't rerun the setup over the existing tables.
4. Review the query result grids in order. For later practice, select and run individual queries without rerunning setup.

## Sample results

- January 2026 payroll totals **458,000** in sample currency units.
- IT has **6 employees**, the largest department; Admin has none.
- **Employee 112** has no recorded attendance in the sample data. Missing records are not classified as absences.

The data is synthetic and should not be used for real payroll or attendance decisions.
