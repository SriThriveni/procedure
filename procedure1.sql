USE  hospital_db;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees (emp_name, department, salary) VALUES
('JACK', 'HR', 45000),
('SATYA', 'IT', 60000),
('SANDHYA', 'Finance', 55000),
('NANI', 'IT', 65000),
('SRI', 'HR', 48000);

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


SET SQL_SAFE_UPDATES = 0;
CALL IncreaseSalaryByDept('IT', 10);
SET SQL_SAFE_UPDATES = 1;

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
