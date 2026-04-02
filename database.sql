-- ============================================
-- Database setup for Employee Web Service
-- ============================================

CREATE DATABASE IF NOT EXISTS fpt_employees;
USE fpt_employees;

CREATE TABLE IF NOT EXISTS employee (
    id      INT          PRIMARY KEY AUTO_INCREMENT,
    name    VARCHAR(100) NOT NULL,
    salary  DOUBLE       NOT NULL
);

-- Sample data
INSERT INTO employee (name, salary) VALUES ('Nguyen Van A', 15000000);
INSERT INTO employee (name, salary) VALUES ('Tran Thi B',   18000000);
INSERT INTO employee (name, salary) VALUES ('Le Van C',     20000000);
