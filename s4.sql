-- Trong SQL, mọi phép so sánh với NULL đều không trả về TRUE hay FALSE, mà trả về UNKNOWN (Ba giá trị logic - Three-valued logic). 
-- Do đó:$10 \neq 1 \rightarrow \text{TRUE}$$10 \neq 2 \rightarrow \text{TRUE}$$10 \neq \text{NULL} \rightarrow \text{UNKNOWN}
-- $Kết quả cuối cùng của phép toán:$$\text{TRUE AND TRUE AND UNKNOWN} \rightarrow \textbf{UNKNOWN}
-- $$Vì mệnh đề WHERE chỉ cho phép những dòng có kết quả là TRUE đi qua, mà tất cả các dòng đều bị trả về UNKNOWN, 
-- kết quả là Marketing nhận được một tập hợp rỗng. Hệ thống không sập về mặt kỹ thuật, nhưng sụp đổ về mặt nghiệp vụ.

CREATE DATABASE IF NOT EXISTS BlackFridaySale;
USE BlackFridaySale;

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE Enrollments (
    enroll_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT
);

INSERT INTO Courses (id, title) 
VALUES 
(1, 'SQL Cơ bản'), 
(2, 'Java Web'), 
(3, 'Python Data');

INSERT INTO Enrollments (course_id) VALUES (1), (2), (NULL);

SELECT id, title 
FROM Courses 
WHERE id NOT IN (SELECT course_id FROM Enrollments);

SELECT id, title 
FROM Courses 
WHERE id NOT IN (SELECT course_id FROM Enrollments WHERE course_id IS NOT NULL);

SELECT c.id, c.title 
FROM Courses c 
WHERE NOT EXISTS (SELECT 1 FROM Enrollments e WHERE e.course_id = c.id);