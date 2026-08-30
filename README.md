# Employee Performance & Productivity Analysis

## Project Overview

This project analyzes employee performance, productivity, salaries, satisfaction, training, overtime, and workforce distribution using **MySQL**.

The purpose of the project is to use SQL queries to explore the employee dataset and identify useful business insights that could support management and workforce decisions.

## Dataset

- **Source:** Kaggle
- **Records:** 100,000 employees
- **Database:** MySQL
- **Table:** `employee.employees`

## Tools Used

- MySQL
- MySQL Workbench
- SQL

## SQL Analysis

The project uses SQL queries to analyze:

- Number of employees by department
- Employees by gender
- Employees by education level
- Employees by job title
- Average monthly salary
- Highest and lowest monthly salary
- Average salary by department
- Highest-paid employees
- Average performance by department
- Average projects handled by department
- Overall employee satisfaction
- Employee satisfaction by department
- Overtime hours by department
- Training hours by department

## Key Findings

### Workforce Distribution

Marketing has the largest number of employees with **11,216**, while HR has the smallest number with **10,960**.

The employee distribution across departments is relatively balanced.

### Gender Distribution

- Male: **48,031**
- Female: **48,001**
- Other: **3,968**

Male and female employees are almost equally represented in the dataset.

### Education

Employees with a Bachelor's degree form the largest education group with **50,041 employees**, followed by High School with **30,004**.

### Salary

- Average monthly salary: **R6,403.21**
- Highest monthly salary: **R9,000**
- Lowest monthly salary: **R3,850**

Engineering has the highest average departmental salary at **R6,417.25**.

### Performance

Engineering has the highest average performance score at **3.02**.

### Productivity

Sales has the highest average number of projects handled at **24.71 projects per employee**.

### Employee Satisfaction

Operations has the highest average satisfaction score at **3.03**, while Customer Support has the lowest at **2.97**.

### Overtime

IT has the highest average overtime at **14.67 hours** per employee.

### Training

Engineering has the highest average training hours at **50.00 hours** per employee.

## Business Insights

1. Engineering shows strong overall performance and also has the highest average salary and training hours.
2. Sales has the highest average productivity based on projects handled.
3. Operations has the highest employee satisfaction.
4. IT has the highest average overtime and may require further workload investigation.
5. Customer Support has the lowest satisfaction score and could benefit from additional employee feedback and workplace improvements.
6. Employee numbers are relatively evenly distributed across departments.

## Recommendations

- Investigate high overtime levels in IT to determine whether workload or staffing adjustments are required.
- Study the practices used by Engineering that may contribute to its strong performance.
- Investigate factors affecting satisfaction in Customer Support.
- Examine successful practices in Sales that could improve productivity in other departments.
- Continue monitoring employee training and performance to determine whether additional training supports better outcomes.

## Project Files

- `Employee_Performance_SQL_Project.sql` — SQL queries used for the analysis.

## Conclusion

This project demonstrates how SQL and MySQL can be used to analyze a large employee dataset and transform raw data into useful business insights.

The analysis highlights differences in salary, performance, productivity, satisfaction, overtime, training, and workforce distribution across departments.
