CREATE DATABASE ss7_bt1;
USE ss7_bt1;

CREATE TABLE courses (
    c_id INT PRIMARY KEY AUTO_INCREMENT,
    c_title VARCHAR(100) NOT NULL,
    c_price DECIMAL(10,2) NOT NULL,
    instructor_id INT NOT NULL
);

INSERT INTO courses (c_title, c_price, instructor_id)
VALUES
('SQL Basic', 500000, 5),
('Java Core', 700000, 5),
('Spring Boot', 900000, 5),
('Python Basic', 500000, 2),
('ReactJS', 700000, 3),
('NodeJS', 1200000, 4),
('Database Design', 900000, 6);

SELECT c_title, c_price
FROM courses
WHERE c_price = (
    SELECT c_price
    FROM courses
    WHERE instructor_id = 5
);

SELECT c_title, c_price
FROM courses
WHERE c_price IN (
    SELECT c_price
    FROM courses
    WHERE instructor_id = 5
);