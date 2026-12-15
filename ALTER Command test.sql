-- Create Database
CREATE DATABASE DDL_Commands;
USE DDL_Commands;

-- Create Table
CREATE TABLE my_table (
    id INT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    created_at TIMESTAMP,
    email_address VARCHAR(100)
);

-- Create Second Table
CREATE TABLE my_table2 (
    id INT,
    description VARCHAR(255)
);

-- 1. Rename name to full_name
ALTER TABLE my_table RENAME COLUMN name TO full_name;

-- 2. Change age INT to BIGINT
ALTER TABLE my_table MODIFY age BIGINT NOT NULL;

-- 3. Add email column
ALTER TABLE my_table ADD email VARCHAR(100);

-- 4. Add middle_name after name
ALTER TABLE my_table ADD middle_name VARCHAR(50) AFTER full_name;

-- 5. Add EMP_Rank as first column
ALTER TABLE my_table ADD EMP_Rank INT FIRST;

-- 6. Change TIMESTAMP to DATETIME
ALTER TABLE my_table MODIFY created_at DATETIME;

-- 7. Change description to TEXT
ALTER TABLE my_table2 MODIFY description TEXT;

-- 8. Make full_name nullable
ALTER TABLE my_table MODIFY full_name VARCHAR(100) NULL;

-- 9. Add Primary Key
ALTER TABLE my_table ADD PRIMARY KEY (id);

-- 10. Drop middle_name
ALTER TABLE my_table DROP COLUMN middle_name;

-- 11. Rename email_address to email
ALTER TABLE my_table RENAME COLUMN email_address TO email;

-- 12. Make age nullable
ALTER TABLE my_table MODIFY age BIGINT NULL;

-- 13. Add Foreign Key
ALTER TABLE my_table2
ADD CONSTRAINT fk_id
FOREIGN KEY (id) REFERENCES my_table(id);

-- 14. Remove Foreign Key
ALTER TABLE my_table2 DROP FOREIGN KEY fk_id;

-- 15. Change name length to 200
ALTER TABLE my_table MODIFY full_name VARCHAR(200);

-- 16. Drop my_table2
DROP TABLE my_table2;

-- 17. Drop Foreign Key fk_id
-- Already dropped in Question 14.
-- Run Question 17 before Question 16 if practicing separately.

-- 18. Drop Primary Key
ALTER TABLE my_table DROP PRIMARY KEY;

-- 19. Drop age column
ALTER TABLE my_table DROP COLUMN age;

-- 20. Drop Database
DROP DATABASE DDL_Commands;