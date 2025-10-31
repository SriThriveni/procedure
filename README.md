# Task 8 - Stored Procedures and Functions  
**SQL Developer Internship 


---

##  Objective  
Learn how to create reusable SQL blocks using Stored Procedures and Functions in MySQL.  

---

##  Tools Used  
- MySQL Workbench


---

##  Deliverables  
 Stored Procedure 
 Function

---

## Task Description  
We are required to create SQL procedures and functions that modularize logic and 
demonstrate use of parameters and conditional statements.

In this task, I have created:
1. A **Stored Procedure** to increase employee salaries by department.  
2. A **Function** to calculate the average salary of a department.  

---

##  SQL Code

### Create Sample Table

```sql
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees (name, department, salary) VALUES
('John', 'IT', 50000),
('Alice', 'HR', 45000),
('Bob', 'IT', 60000),
('Mary', 'Finance', 55000),
('David', 'IT', 48000);

DELIMITER $$

CREATE PROCEDURE IncreaseSalaryByDept (
    IN dept_name VARCHAR(50),
    IN percent_increase DECIMAL(5,2)
)
BEGIN
    UPDATE employees
    SET salary = salary + (salary * percent_increase / 100)
    WHERE department = dept_name;
END $$

DELIMITER ;

CALL IncreaseSalaryByDept('IT', 10);

DELIMITER $$

CREATE FUNCTION AnnualSalary(monthly_salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE annual DECIMAL(10,2);
    SET annual = monthly_salary * 12;
    RETURN annual;
END $$

DELIMITER ;

SELECT emp_name, salary AS Monthly, AnnualSalary(salary) AS Annual
FROM employees;

DELIMITER $$

CREATE PROCEDURE GetBonus (
    IN emp_id_input INT,
    OUT bonus DECIMAL(10,2)
)
BEGIN
    DECLARE emp_salary DECIMAL(10,2);
    SELECT salary INTO emp_salary FROM employees WHERE emp_id = emp_id_input;
    
    IF emp_salary > 60000 THEN
        SET bonus = emp_salary * 0.10;
    ELSE
        SET bonus = emp_salary * 0.05;
    END IF;
END $$

DELIMITER ;

CALL GetBonus(2, @bonus);
SELECT @bonus AS EmployeeBonus;
