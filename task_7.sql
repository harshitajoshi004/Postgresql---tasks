-- Create a database named novatech_hr_db.
CREATE DATABASE Novatech_HR_DB;

-- Task A1 — Build and Load : Create all four tables described in Section 4 and 
-- import all four CSV files into them.
CREATE TABLE Employees(
    Emp_id SERIAL,
    Full_name text,
    Department text,
    Designation text,
    Salary NUMERIC,
    Hire_date DATE,
    Work_Location text
);
CREATE TABLE Leave_Records (
    Leave_id INT,
    Emp_id INT,
    Leave_type text,
    Leave_days INT,
    Leave_date DATE,
    Status text
);

CREATE TABLE Expense_Claims (
    Claim_id INT,
    Emp_id INT,
    Department text,
    Claim_category text,
    Claim_amount NUMERIC,
    Claim_date DATE,
    Approval_status text
);

CREATE TABLE Training_Records (
    Training_id INT,
    Emp_id INT,
    Course_name text,
    Hours_completed INT,
    Training_cost NUMERIC,
    Completion_date DATE,
    Result_status text
);

-- Task A2 — Completeness Check  For each of the four tables, report how many rows it holds. 
-- For the columns employees.salary, employees.designation, leave_records.status, expense_claims.approval_status, 
-- and training_records.result_status, also report how many rows actually hold a value.
SELECT 
	COUNT(*) AS Total_Rows,
	COUNT(Salary) AS Salary_Non_Null,
	COUNT(Designation) AS Designation_Non_Null
FROM Employees;

SELECT 
	COUNT(*) AS Total_Rows,
	COUNT(Status) AS Status_Non_Null
FROM Leave_Records;

SELECT 
	COUNT(*) AS Total_Rows,
	COUNT(Approval_status) AS Approval_status_Non_Null
FROM Expense_Claims;

SELECT 
	COUNT(*) AS Total_Rows,
	COUNT(Result_status) AS Result_status_Non_Null
FROM Training_Records;

-- Task A3 — First-Look Ranges : Before any cleaning, 
-- find: the lowest and highest salary; the earliest and latest hire date; 
-- the average salary (write this number down — you need it again in Task E3); 
-- the smallest and largest claim amount; and the shortest and longest leave. 
-- Then write 2–3 sentences on any value that looks impossible.
SELECT 
	MIN(Salary) AS Lowest_Salary,
	MAX(Salary) AS Highest_Salary,
	MIN(Hire_date) AS Earliest_Hire_Date,
	MAX(Hire_date) AS Latest_Hire_Date,
	AVG(Salary) AS Average_Salary
FROM Employees;

SELECT
	MAX(Claim_amount) AS Largest_Claim_Amount,
	MIN(Claim_amount) AS Smallest_Claim_Amount
FROM Expense_Claims;

SELECT 
	MAX(Leave_days) AS Longest_Leave,
	MIN(Leave_days) AS Shortest_Leave
FROM Leave_Records;

-- Task B1 — Missing Value Audit : For each of the five columns named in Task A2, 
-- work out how many rows are missing a value
SELECT 
	COUNT(*) AS Missing Salary
	FROM Employees
WHERE Salary IS NULL;

SELECT 
	COUNT(*) AS Missing_Designation
	FROM Employees
WHERE Designation IS NULL;

SELECT 
	COUNT(*) AS Status_Missing
	FROM Leave_Records
WHERE Status IS NULL;

SELECT 
	COUNT(*) AS Approval_status_Missing
	FROM Expense_Claims
WHERE Approval_status IS NULL

SELECT 
	COUNT(*) AS Result_status_Missing
	FROM Training_Records
WHERE Result_status IS NULL

-- Task B2 — Impossible Values : Find how many rows hold a value that could not exist in the real world in employees.salary, 
-- leave_records.leave_days, expense_claims.claim_amount, and training_records.hours_completed. 
-- Also list the employees with an impossible salary.
SELECT Emp_id , Full_name , Salary
	FROM Employees
WHERE Salary <= (SELECT MIN(Salary) FROM Employees);

SELECT 
	COUNT(*)
	FROM Leave_Records
WHERE Leave_days <= (SELECT MIN(Leave_days) FROM Leave_Records);

SELECT 
	COUNT(*)
	FROM Expense_Claims
WHERE Claim_amount <= (SELECT MIN(Claim_amount) FROM Expense_Claims);

SELECT 
	COUNT(*)
	FROM Training_Records
WHERE Hours_completed <= (SELECT MIN(Hours_completed) FROM Training_Records);
	
-- Task B3 — Duplicate Detection : Work out how many extra duplicate rows exist in employees and in expense_claims, 
-- and list the emp_id and claim_id values involved. Do not change any data yet.
SELECT
    COUNT(Emp_id) AS Non_Null_Emp_id,
    COUNT(DISTINCT Emp_id) AS Distinct_Emp_id,
    (COUNT(Emp_id) - COUNT(DISTINCT Emp_id)) AS Extra_Duplicate_Rows
FROM Employees;

SELECT 
    Emp_id,
    COUNT(Emp_id) AS total_count
FROM Employees
GROUP BY Emp_id
HAVING COUNT(Emp_id) > 1;

SELECT
    COUNT(Claim_id) AS Non_Null_Claim_id,
    COUNT(DISTINCT Claim_id) AS Distinct_Claim_id,
    (COUNT(Claim_id) - COUNT(DISTINCT Claim_id)) AS Extra_Duplicate_Rows
FROM Expense_Claims;

SELECT 
    Claim_id,
    COUNT(Claim_id) AS total_count
FROM Expense_Claims
GROUP BY Claim_id
HAVING COUNT(Claim_id) > 1;

-- Task B4 — Standardizing Text: Bring employees.department, expense_claims.department, leave_records.leave_type, 
-- and expense_claims.claim_category to one consistent spelling per real-world value (you decide the canonical form). 
-- Prove the result is clean by showing each column's distinct values with their row counts.
UPDATE Employees
SET Department = 'Operations'
WHERE Department = 'operations' OR Department = 'OPERATIONS';

UPDATE Employees
SET Department = 'Engineering'
WHERE Department = 'engineering' OR Department = 'ENGINEERING';

UPDATE Employees
SET Department = 'Sales'
WHERE Department = 'SALES' OR Department = 'sales';

UPDATE Employees
SET Department = 'Finance'
WHERE Department = 'finance' UNPAID;

UPDATE Employees
SET Department = 'HR'
WHERE Department = 'hr';

UPDATE Employees
SET Department = 'Marketing'
WHERE Department = 'MARKETING';

UPDATE Leave_Records
SET Leave_type = 'Unpaid'
WHERE Leave_type = 'UNPAID' OR Leave_type = 'unpaid';

UPDATE Leave_Records
SET Leave_type = 'Earned'
WHERE Leave_type = 'EARNED' OR Leave_type = 'earned';

UPDATE Leave_Records
SET Leave_type = 'Sick'
WHERE Leave_type = 'SICK' OR Leave_type = 'sick';

UPDATE Leave_Records
SET Leave_type = 'Casual'
WHERE Leave_type = 'CASUAL' OR Leave_type = 'casual';

UPDATE Expense_Claims
SET Claim_category = 'Training'
WHERE Claim_category = 'training' OR Claim_category = 'TRAINING';

UPDATE Expense_Claims
SET Claim_category = 'Client Entertainment'
WHERE Claim_category = 'CLIENT ENTERTAINMENT' OR Claim_category = 'client entertainment';

UPDATE Expense_Claims
SET Claim_category = 'Equipment'
WHERE Claim_category = 'EQUIPMENT' OR Claim_category = 'equipment';

UPDATE Expense_Claims
SET Claim_category = 'Travel'
WHERE Claim_category = 'TRAVEL' OR Claim_category = 'travel';

UPDATE Expense_Claims
SET Claim_category = 'Office Supplies'
WHERE Claim_category = 'office supplies' OR Claim_category = 'OFFICE SUPPLIES';

UPDATE Expense_Claims
SET Claim_category = 'Software'
WHERE Claim_category = 'SOFTWARE' OR Claim_category = 'software';

UPDATE Expense_Claims
SET Department = 'Operations'
WHERE Department = 'operations' OR Department = 'OPERATIONS';

UPDATE Expense_Claims
SET Department = 'Engineering'
WHERE Department = 'engineering' OR Department = 'ENGINEERING';

UPDATE Expense_Claims
SET Department = 'Marketing'
WHERE Department = 'marketing' OR Department = 'MARKETING';

UPDATE Expense_Claims
SET Department = 'HR'
WHERE Department = 'hr';

UPDATE Expense_Claims
SET Department = 'Finance'
WHERE Department = 'FINANCE' OR Department = 'finance';

UPDATE Expense_Claims
SET Department = 'Sales'
WHERE Department = 'SALES' OR Department = 'sales';

UPDATE Expense_Claims
SET Department = 'Finance'
WHERE Department = 'FINANCE' OR Department = 'finance';


SELECT 
	DISTINCT Department AS Distinct_Department,
	COUNT(Department) AS Total_Department
FROM Employees
GROUP BY Department;

SELECT 
	DISTINCT Department AS Distinct_Department,
	COUNT(Department) AS Row_Count
FROM Employees
GROUP BY Department;

SELECT 
	DISTINCT Department AS Distinct_Department,
	COUNT(Department) AS Row_Count
FROM Expense_Claims
GROUP BY Department;

SELECT 
	DISTINCT Leave_type AS Distinct_Leave_Type,
	COUNT(Leave_type) AS Row_Count
FROM Leave_Records
GROUP BY Leave_type;

-- Task B5 — Repairing the Data : Make sure every duplicated record in employees and expense_claims 
-- remains exactly once. Then deal with the impossible values from Task B2 so they no longer distort any calculation. 
-- Choose your own method for each, apply it, and justify each choice in 1–2 sentences. Re-run your Task B2 and B3 
-- checks to prove the data is now clean.
SELECT Emp_id
FROM Employees
GROUP BY Emp_id
HAVING COUNT(*) > 1;

DELETE FROM Employees
WHERE Emp_id = 1036
   OR Emp_id = 1032
   OR Emp_id = 1051;

SELECT Claim_id
FROM Expense_Claims
GROUP BY Claim_id
HAVING COUNT(*) > 1;

DELETE FROM Expense_Claims
WHERE Claim_id = 7082
   OR Claim_id = 7026
   OR Claim_id = 7062;

UPDATE Employees
SET salary = NULL
WHERE emp_id = 1031;

UPDATE Leave_Records
SET Leave_days = NULL
WHERE Leave_id = 2149;

UPDATE Expense_Claims
SET Claim_amount = NULL
WHERE Claim_id = 7163;

UPDATE Training_Records
SET Hours_completed = NULL
WHERE Training_id = 5008;

-- Task C1 — Payroll Snapshot : In a single query on employees, report: 
-- how many employees have a usable salary, the total payroll, the average salary, the lowest salary, the highest salary, 
-- and the gap between the highest and lowest.
SELECT
    COUNT(Salary) AS Total_Employees_With_Salary,
    SUM(Salary) AS Total_Payroll,
    AVG(Salary) AS Average_Salary,
    MIN(Salary) AS Lowest_Salary,
    MAX(Salary) AS Highest_Salary,
    MAX(Salary) - MIN(Salary) AS Salary_Gap
FROM Employees
WHERE Salary IS NOT NULL;

-- Task C2 — Department Breakdown : For each department, report its headcount, 
-- how many of those employees have a salary recorded, its total payroll, and its average salary. 
-- Put the department with the largest payroll first.
SELECT COUNT(*) AS Headcount
FROM Employees;

SELECT COUNT(Salary) AS Salary_Recorded 
FROM Employees;

SELECT
    Department,
    COUNT(*) AS Headcount,
    COUNT(Salary) AS Employees_With_Salary,
    SUM(Salary) AS Total_Payroll,
    AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department
ORDER BY Total_Payroll DESC; 

-- Task C3 — Recent Hires Pay Check : For each department, 
-- find the average salary of only those employees hired on or after 2021-01-01 who also have a designation recorded. 
-- Put the highest average first.
SELECT
    Department,
    AVG(Salary) AS Average_Salary
FROM Employees
WHERE Hire_date >= '2021-01-01'
  AND Designation IS NOT NULL
GROUP BY Department
ORDER BY Average_Salary DESC;

-- Task C4 — Leave Load : Considering only approved leave, report for each leave type: 
-- the number of requests, the total days taken, the average days per request, and the longest single leave. 
-- Put the leave type with the most total days first.
SELECT 
    Leave_type,
    COUNT(*) AS Approved_Leaves,
    SUM(Leave_days) AS Total_Leaves,
    AVG(Leave_days) AS Average_days_per_request,
    MAX(Leave_days) AS Longest_single_leave
FROM Leave_Records
WHERE Status = 'Approved'
GROUP BY Leave_type
ORDER BY Total_Leaves DESC;

-- Task C5 — Choose Your Own Aggregates Management asks: "For each claim category,
-- what is the typical, smallest, and largest approved claim above a minimum amount, and how much was approved in total?" 
-- You decide the minimum amount, which calculations answer each part, and how to order the result.
SELECT 
	Claim_category,
	AVG(Claim_amount) AS Avg_Approed_CLaim_Amount,
	MIN(Claim_amount) AS Smallest_Approved_Claim_Amount,
	MAX(Claim_amount) AS Largest_Approved_Claim_Amount,
	SUM(Claim_amount) AS Total_Approved_Claim_Amount
FROM Expense_Claims
WHERE Approval_status = 'Approved'
	AND Claim_amount > 0
GROUP BY Claim_category
ORDER BY Total_Approved_Claim_Amount DESC;

-- Task D1 — Employees With Any Approved Activity : List every emp_id that has either an approved 
-- leave record or an approved expense claim, each appearing once, in ascending order.
SELECT Emp_id , Status FROM Leave_Records
WHERE Status = 'Approved'

UNION

SELECT Emp_id , Approval_status FROM Expense_Claims
WHERE Approval_status = 'Approved'
ORDER BY Emp_id DESC;

-- Task D2 — Fully Engaged Employees : List every emp_id that appears in all three of 
-- leave_records, expense_claims, and training_records, in ascending order.
SELECT Emp_id FROM Leave_Records

INTERSECT

SELECT Emp_id FROM Expense_Claims

INTERSECT

SELECT Emp_id FROM Training_Records
ORDER BY Emp_id ASC;

-- Task D3 — Integrity Check Produce three separate lists: 
-- (a) emp_id values in expense_claims that do not exist in employees; 
-- (b) employees who have never taken any leave; 
-- (c) employees with no training record.
SELECT Emp_id FROM Expense_Claims

EXCEPT

SELECT Emp_id FROM Employees;

SELECT Emp_id FROM Employees

EXCEPT 

SELECT Emp_id FROM Leave_Records;

SELECT Emp_id FROM Employees

EXCEPT 

SELECT Emp_id FROM Training_Records;

-- Task D4 — Activity Summary Table : Produce a single three-row result with one row per 
-- record source (leave, claims, training), showing the total number of records and the number of different employees 
-- involved in each.

SELECT
    'Leave' AS Record_Source,
	COUNT (*) AS Total_Records,
	COUNT (DISTINCT Emp_id) AS Different_Employees
FROM Leave_Records

UNION ALL

SELECT
    'Claims' AS Record_Source,
	COUNT (*) AS Total_Records,
	COUNT (DISTINCT Emp_id) AS Different_Employees
FROM Expense_Claims

UNION ALL

SELECT
    'Training' AS Record_Source,
	COUNT (*) AS Total_Records,
	COUNT (DISTINCT Emp_id) AS Different_Employees
FROM Training_Records;

-- Task D5 — Filtered Set Combination : Which employees passed a training course completed 
-- during 2024 but took no approved leave at all during 2024? List their emp_id values in ascending order. 
-- Think about where each filter has to sit.
SELECT Emp_id FROM Training_Records
WHERE Result_status = 'Passed'
	AND Completion_date BETWEEN '2024-01-01' AND '2024-12-31'

EXCEPT

SELECT Emp_id FROM Leave_Records
WHERE Leave_date BETWEEN '2024-01-01' AND '2024-12-31'
	AND Status = 'Rejected';

-- Task E1 — Payroll Concentration : Find the three departments with the largest total payroll, 
-- showing headcount and average salary alongside.
SELECT 
	Department,
	SUM(Salary) AS Total_Payroll,
	COUNT(*) AS Headcount,
	AVG(Salary) AS Avg_Salary
FROM Employees
GROUP BY Department;

-- Task E3 — Cleaning Impact (5 marks, Difficulty: Very Hard) Compare the average salary and the headcount 
-- you saw before cleaning (Task A3 and Task A2) with the values after cleaning (Task C1). 
-- Write 4–5 sentences explaining what caused each difference.
SELECT 
	COUNT(*) AS Headcount,
	AVG(Salary) AS Average_Salary
FROM Employees;

SELECT
	COUNT(*) AS Headcount,
    AVG(Salary) AS Average_Salary
FROM Employees
WHERE Salary IS NOT NULL;

-- Business problem: Management wants to understand the cost and profile of employees who invest in learning but are rarely absent. 
-- Define this group as employees who have at least one 'Passed' training record and no 'Approved' leave record at all.

-- Build the report in stages:

-- 1. Find the emp_id values that belong to this group.
-- 2. Carry that list across by hand into your next queries (your notes do not cover nesting one query inside another). 
	-- For this group, report in one row: headcount, total payroll, average salary, lowest salary, and highest salary.
-- 3. For the same group, report the headcount and the average salary for each department, 
	-- with the most senior-paid department first.
-- 4. For the same group, find the total approved claim amount and the total training cost.
-- 5. Work out the average approved claim per group member and the average training cost per group member.
-- 6. Present everything as one final report table, one row per metric.
-- 7. Write an executive summary (4–5 sentences): who this group is, what they cost, and what you recommend.

-- 1
SELECT Emp_id
FROM Training_Records
WHERE Result_status = 'Passed'

EXCEPT

SELECT Emp_id
FROM Leave_Records
WHERE Status = 'Approved'

ORDER BY Emp_id ASC;

-- 2
SELECT
    COUNT(*) AS Headcount,
    SUM(Salary) AS Total_Payroll,
    AVG(Salary) AS Average_Salary,
    MIN(Salary) AS Lowest_Salary,
    MAX(Salary) AS Highest_Salary
FROM Employees
WHERE Emp_id IN (SELECT Emp_id
FROM Training_Records
WHERE Result_status = 'Passed'

EXCEPT

SELECT Emp_id
FROM Leave_Records
WHERE Status = 'Approved'

ORDER BY Emp_id ASC);

--3
SELECT
	
    COUNT(*) AS Headcount,
    AVG(Salary) AS Average_Salary
FROM Employees
WHERE Emp_id IN (SELECT Emp_id
FROM Training_Records
WHERE Result_status = 'Passed'

EXCEPT

SELECT Emp_id
FROM Leave_Records
WHERE Status = 'Approved'

ORDER BY Emp_id ASC)
GROUP BY Department
ORDER BY Average_Salary DESC;

-- 4
SELECT
	SUM(Claim_amount) AS Total_Approved_Claim_Amount
FROM Expense_Claims
WHERE Emp_id IN (
SELECT Emp_id
FROM Training_Records
WHERE Result_status = 'Passed'

EXCEPT

SELECT Emp_id
FROM Leave_Records
WHERE Status = 'Approved'

ORDER BY Emp_id ASC
);

SELECT
	SUM(Training_cost) AS Total_Traning_Cost
FROM Training_Records
WHERE Emp_id IN (
SELECT Emp_id
FROM Training_Records
WHERE Result_status = 'Passed'

EXCEPT

SELECT Emp_id
FROM Leave_Records
WHERE Status = 'Approved'

ORDER BY Emp_id ASC
);
