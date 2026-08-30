USE employee;


CREATE TABLE employees (
    Employee_ID INT,
    Department VARCHAR(100),
    Gender VARCHAR(20),
    Age INT,
    Job_Title VARCHAR(100),
    Hire_Date DATE,
    Years_At_Company INT,
    Education_Level VARCHAR(100),
    Performance_Score INT,
    Monthly_Salary DECIMAL(10,2),
    Work_Hours_Per_Week INT,
    Projects_Handled INT,
    Overtime_Hours INT,
    Sick_Days INT,
    Remote_Work_Frequency INT,
    Team_Size INT,
    Training_Hours INT,
    Promotions INT,
    Employee_Satisfaction_Score DECIMAL(4,2),
    Resigned TINYINT
);



SET GLOBAL local_infile = 1;

SHOW GLOBAL VARIABLES LIKE 'local_infile';


SHOW VARIABLES LIKE 'secure_file_priv';

USE employee;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Extended_Employee_Performance_and_Productivity_Data.csv'
INTO TABLE employees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


SELECT * FROM employees;



ALTER TABLE employee.employees
MODIFY Resigned VARCHAR(5);

TRUNCATE TABLE employee.employees;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Extended_Employee_Performance_and_Productivity_Data.csv'
INTO TABLE employee.employees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Check the total number of employee records
SELECT COUNT(*) AS total_records
FROM employee.employees;


-- Check the structure of the table.
DESCRIBE employee.employees;




-- Check for missing values in important employee fields.
SELECT
    COUNT(*) AS total_records,
    COUNT(Employee_ID) AS employee_id_available,
    COUNT(Age) AS age_available,
    COUNT(Gender) AS gender_available,
    COUNT(Department) AS department_available,
    COUNT(Job_Title) AS job_title_available,
    COUNT(Monthly_Salary) AS salary_available,
    COUNT(Performance_Score) AS performance_available,
    COUNT(Projects_Handled) AS projects_available,
    COUNT(Employee_Satisfaction_Score) AS satisfaction_available,
    COUNT(Resigned) AS resigned_available
FROM employee.employees;



-- Check whether the same Employee_ID appears more than once.
SELECT
    Employee_ID,
    COUNT(*) AS duplicate_count
FROM employee.employees
GROUP BY Employee_ID
HAVING COUNT(*) > 1;




-- Check for impossible or suspicious numerical values.
SELECT *
FROM employee.employees
WHERE Age < 0
   OR Monthly_Salary < 0
   OR Projects_Handled < 0
   OR Work_Hours_Per_Week < 0
   OR Overtime_Hours < 0
   OR Training_Hours < 0
   OR Sick_Days < 0
   OR Years_At_Company < 0;
   
   
   -- View the first 10 employees
SELECT *
FROM employees
LIMIT 10;


-- Number of employees by department
SELECT 
    Department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Department
ORDER BY employee_count DESC;


-- Employees by gender
SELECT 
    Gender,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Gender
ORDER BY employee_count DESC;


-- Employees by education level
SELECT 
    Education_Level,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Education_Level
ORDER BY employee_count DESC;



-- Employees by job title
SELECT 
    Job_Title,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Job_Title
ORDER BY employee_count DESC;


-- Average salary
SELECT 
    ROUND(AVG(Monthly_Salary), 2) AS average_monthly_salary
FROM employees;


-- Highest salary
SELECT 
    MAX(Monthly_Salary) AS highest_monthly_salary
FROM employees;


-- Lowest salary
SELECT 
    MIN(Monthly_Salary) AS lowest_monthly_salary
FROM employees;


-- Average salary by department
SELECT 
    Department,
    ROUND(AVG(Monthly_Salary), 2) AS average_salary
FROM employees
GROUP BY Department
ORDER BY average_salary DESC;


-- Highest-paid employees
SELECT 
    Employee_ID,
    Department,
    Job_Title,
    Monthly_Salary
FROM employees
ORDER BY Monthly_Salary DESC
LIMIT 10;

-- Which department has the highest average performance?
SELECT
    Department,
    ROUND(AVG(Performance_Score), 2) AS average_performance
FROM employees
GROUP BY Department
ORDER BY average_performance DESC;



-- Which department is the most productive?
SELECT
    Department,
    ROUND(AVG(Projects_Handled), 2) AS average_projects
FROM employees
GROUP BY Department
ORDER BY average_projects DESC;





-- What is the average employee satisfaction score?
SELECT
    ROUND(AVG(Employee_Satisfaction_Score), 2) AS average_satisfaction
FROM employees;


-- Which department has the highest employee satisfaction?
SELECT
    Department,
    ROUND(AVG(Employee_Satisfaction_Score), 2) AS average_satisfaction
FROM employees
GROUP BY Department
ORDER BY average_satisfaction DESC;


-- Which department works the most overtime?
SELECT
    Department,
    ROUND(AVG(Overtime_Hours), 2) AS average_overtime_hours
FROM employees
GROUP BY Department
ORDER BY average_overtime_hours DESC;



-- Which department receives the most training?
SELECT
    Department,
    ROUND(AVG(Training_Hours), 2) AS average_training_hours
FROM employees
GROUP BY Department
ORDER BY average_training_hours DESC;


-- Which department has the highest average overtime and lowest satisfaction?
SELECT
    Department,
    ROUND(AVG(Overtime_Hours), 2) AS average_overtime_hours,
    ROUND(AVG(Employee_Satisfaction_Score), 2) AS average_satisfaction
FROM employees
GROUP BY Department
ORDER BY average_overtime_hours DESC;

