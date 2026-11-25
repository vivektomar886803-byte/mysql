DROP DATABASE IF EXISTS interview_commands_practice;
CREATE DATABASE interview_commands_practice;
USE interview_commands_practice;

SET autocommit = 1;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(60) NOT NULL,
    department VARCHAR(30) NOT NULL,
    city VARCHAR(40),
    salary DECIMAL(10, 2) CHECK (salary > 0),
    employment_status ENUM('Active', 'Inactive') DEFAULT 'Active',
    phone VARCHAR(15) UNIQUE
) ENGINE = InnoDB;

-- 3. Insert sample records
INSERT INTO employees
    (employee_id, employee_name, department, city, salary, employment_status, phone)
VALUES
    (1, 'Rahul Sharma', 'IT', 'Delhi', 45000.00, 'Active', '9000000001'),
    (2, 'Priya Verma', 'HR', 'Mumbai', 42000.00, 'Active', '9000000002'),
    (3, 'Amit Patel', 'Sales', 'Ahmedabad', 38000.00, 'Inactive', '9000000003'),
    (4, 'Anjali Singh', 'IT', 'Kolkata', 50000.00, 'Active', '9000000004'),
    (5, 'Vijay Kumar', 'Finance', 'Bangalore', 55000.00, 'Active', '9000000005'),
    (6, 'Sanjay Reddy', 'Sales', 'Hyderabad', 36000.00, 'Active', '9000000006'),
    (7, 'Megha Iyer', 'IT', 'Chennai', 48000.00, 'Active', '9000000007'),
    (8, 'Neha Gupta', 'HR', 'Delhi', 32000.00, 'Inactive', '9000000008'),
    (9, 'Arjun Mehta', 'Finance', 'Pune', 52000.00, 'Active', '9000000009'),
    (10, 'Pooja Shah', 'Sales', 'Mumbai', 40000.00, 'Active', '9000000010');
    
select * FROM staff;

insert into staff
            (employee_id, employee_name, department, work_city, salary, employment_status, phone)
values(11, 'kran malhotra', 'IT','noida','41000.00','active','9000000011');


insert into staff
            (employee_id, employee_name, department, work_city, salary, employment_status, phone)
values(12, 'simran kaur','HR','Delhi','35000.00','Active','9000000012'),
	(13, 'Rohan Das', 'Sales', 'Pune', '33000.00', 'Inactive', '9000000013');

update employees set city = 'Gurgaon',salary = '46000.00'
where employee_id = 11;

update employees SET salary = salary * 1.10
where employee_id IN (1, 4, 7);
select * FROM employees;

delete from employees
where employee_id IN (3,8,13);

alter table employees
add column  email varchar(100) null;


alter table employees 
modify column phone varchar(20);
describe employees;

alter table employees
change city work_city varchar(40) ;

alter table employees
drop column email;

rename table employees to staff;

START transaction;
 
 INSERT INTO
          staff (employee_id, employee_name, department, work_city, salary, employment_status, phone)
values(14, 'nisha rao','IT','noida','44000.00','active','9000000014');


update staff set salary = '45000.00'
where employee_id = 2 ;

COMMIT;
ROLLBACK;


START TRANSACTION;

update staff set salary = '60000.00'
where employee_id = 5;

delete from  staff
where employee_id = 6;

ROLLBACK;

SELECT * FROM STAFF;

START TRANSACTION;


UPDATE STAFF SET SALARY = '47000.00'
WHERE EMPLOYEE_ID = 14;

SAVEPOINT SALARY_SAVED;


UPDATE STAFF SET WORK_CITY = 'JAIPUR'
WHERE EMPLOYEE_ID = 14;

SAVEPOINT CITY_SAVED;

delete FROM staff
where employee_id = 14;


ROLLBACK TO savepoint CITY_SAVED;

COMMIT;


START TRANSACTION;

TRUNCATE TABLE STAFF;

ROLLBACK;


DROP DATABASE interview_commands_practice;





