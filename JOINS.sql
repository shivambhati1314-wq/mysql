CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);

CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

-- question o1
SELECT employee_name, department_name
FROM employees
JOIN departments
ON employees.department_id = departments.department_id;

-- question 02
SELECT employee_name, department_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id;

-- question 03
SELECT department_name, employee_name
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id;

-- question 04 
SELECT employee_name
FROM employees
WHERE department_id IS NULL;

-- question 05
SELECT department_name
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
WHERE employee_id IS NULL;

-- question 06 
SELECT employee_name, location
FROM employees
JOIN departments
ON employees.department_id = departments.department_id
WHERE location = 'Noida';

-- question 07
SELECT employee_name, salary
FROM employees
JOIN departments
ON employees.department_id = departments.department_id
WHERE department_name = 'IT'
AND salary > 55000;

-- question 08
SELECT employee_name, department_name, salary
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id
ORDER BY salary DESC;

-- question 09
SELECT employee_name, department_name
FROM employees
CROSS JOIN departments;

-- question 10
SELECT employee_name, department_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id
UNION
SELECT employee_name, department_name
FROM employees
RIGHT JOIN departments
ON employees.department_id = departments.department_id;

-- question 11
SELECT department_name,
COUNT(employee_id) AS total
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
GROUP BY department_name;

-- question 12
SELECT department_name,
IFNULL(SUM(salary), 0) AS total_salary
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
GROUP BY department_name;

-- question 13
SELECT department_name,
COUNT(employee_id) AS total
FROM departments
JOIN employees
ON departments.department_id = employees.department_id
GROUP BY department_name
HAVING COUNT(employee_id) >= 2;

-- question 14
SELECT department_name,
AVG(salary) AS average_salary
FROM departments
JOIN employees
ON departments.department_id = employees.department_id
GROUP BY department_name;

-- question 15 
SELECT employee_name, department_name, salary
FROM employees
JOIN departments
ON employees.department_id = departments.department_id
WHERE salary IN (SELECT MAX(salary)
				 FROM employees
				 GROUP BY department_id);

-- question 16
SELECT employee_name, salary
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department_id = e.department_id);
    
-- question 17
SELECT e.employee_name,
m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- question 18
SELECT e1.employee_name, e2.employee_name
FROM employees e1
JOIN employees e2
ON e1.department_id = e2.department_id
WHERE e1.employee_id < e2.employee_id;

-- question 19
SELECT department_name, employee_name, salary
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
AND salary > 50000;


-- qestion 20
SELECT m.employee_name,
COUNT(e.employee_id) AS total
FROM employees e
JOIN employees m
ON e.manager_id = m.employee_id
GROUP BY m.employee_name
HAVING COUNT(e.employee_id) >= 2;