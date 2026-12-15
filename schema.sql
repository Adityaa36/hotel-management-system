CREATE DATABASE IF NOT EXISTS hms;
USE hms;

CREATE TABLE IF NOT EXISTS login (
    username VARCHAR(25),
    password VARCHAR(25)
);

INSERT INTO login (username, password)
SELECT 'admin', '12345'
WHERE NOT EXISTS (SELECT 1 FROM login WHERE username = 'admin');

CREATE TABLE IF NOT EXISTS employee (
    name VARCHAR(40),
    age VARCHAR(10),
    gender VARCHAR(15),
    job VARCHAR(30),
    salary VARCHAR(15),
    phone VARCHAR(20),
    aadhar VARCHAR(30),
    email VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS room (
    room_number VARCHAR(10),
    availability VARCHAR(20),
    clean_status VARCHAR(20),
    price VARCHAR(20),
    bed_type VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS driver (
    name VARCHAR(30),
    age VARCHAR(10),
    gender VARCHAR(15),
    company VARCHAR(30),
    brand VARCHAR(30),
    available VARCHAR(20),
    location VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS customer (
    document VARCHAR(20),
    number VARCHAR(30),
    name VARCHAR(30),
    gender VARCHAR(15),
    country VARCHAR(30),
    room_number VARCHAR(10),
    status VARCHAR(80),
    deposit VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS department (
    department VARCHAR(40),
    budget VARCHAR(30)
);

INSERT INTO department (department, budget)
SELECT * FROM (
    SELECT 'Front Office' AS department, '500000' AS budget
    UNION ALL SELECT 'Housekeeping', '40000'
    UNION ALL SELECT 'Food and Beverage', '23000'
    UNION ALL SELECT 'Kitchen or Food Production', '540000'
    UNION ALL SELECT 'Security', '320000'
) AS seed
WHERE NOT EXISTS (SELECT 1 FROM department LIMIT 1);
