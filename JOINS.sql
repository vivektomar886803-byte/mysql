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

select * from departments;
select * from employees;

-- QUESTION - 1
select employee_name,department_name
from departments
inner join employees
on employees.department_id = departments.department_id;

-- QUESTION - 2
select employee_name,department_name
from departments
right join employees
on employees.department_id = departments.department_id;

-- QUESTION - 3
select employee_name,department_name
from departments
left join employees
on employees.department_id = departments.department_id;

-- QUESTION - 4
select employees_name
from employees 
where employees_name is not null;

-- QUESTION - 5
select employee_name
from employees
where department_id is null;

-- -- QUESTION - 6
SELECT d.department_id, d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

-- QUESTION - 7
select employee_name,department_name
from employees
inner join departments
on employees.department_id = departments.department_id
where location = 'noida';

-- QUESTION - 8
select employee_name,department_name
from employees
inner join departments
on employees.department_id = departments.department_id
where salary > '55000' and department_name = 'IT';

-- QUESTION - 9
select employee_name,department_name,salary
from employees
inner join departments
on employees.department_id = departments.department_id
order by salary desc;

-- QUESTION - 10
select employee_name,department_name
from employees
cross join departments;

-- QUESTION - 11
SELECT 
    e.employee_name,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id

UNION ALL

SELECT 
    e.employee_name,
    d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id
WHERE e.employee_id IS NULL;

-- QUESTION - 12
SELECT
    d.department_name,
    COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

--
SELECT
    d.department_name,
    COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;



-- QUESTION - 13
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) >= 2;

-- QUESTION - 14
SELECT Department_name,
      avg(salary) as total
from departments
join employees
on employees.department_id = departments.department_id
group by  departments.department_id , departments.department_name;


-- QUESTION - 15
SELECT
    e.employee_name,
    e.department_id,
    e.salary
FROM employees e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- QUESTION - 16
SELECT
    e.employee_name,
    e.department_id,
    e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);


-- QUESTION - 17
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- QUESTION - 18
SELECT
    e1.employee_name AS employee1,
    e2.employee_name AS employee2
FROM employees e1
JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;


-- QUESTION - 19
SELECT
    d.department_name,
    e.employee_name,
    e.salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
AND e.salary > 50000;

-- QUESTION - 20
SELECT
    m.employee_name AS manager,
    COUNT(e.employee_id) AS total_employees
FROM employees e
JOIN employees m
ON e.manager_id = m.employee_id
GROUP BY m.employee_id, m.employee_name
HAVING COUNT(e.employee_id) >= 2;


