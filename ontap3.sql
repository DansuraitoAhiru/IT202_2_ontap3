CREATE DATABASE edu_pro;
use edu_pro;

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 3) NOT NULL CHECK (salary >= 0)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(10, 3) NOT NULL CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO teachers (teacher_name, salary)
VALUES
	('Dansuraito Ahiru', 15000.000),
	('Dick Grayson', 18000.000),
	('Phú Lê', 20000.000);
    
INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) 
VALUES
	('SQL Cơ bản', 1, 3, 2000.000),
	('SQL Nâng cao', 1, 4, 2500.000),
	('Lập trình WEB', 2, 3, 3000.000),
	('Tiêng Anh A12', 2, 4, 2800.000),
	('IT', 3, 5, 4000.000),
	('Tiếng Nhật N4', NULL, 3, 5500.000);  -- chưa phân công giảng viên
    
INSERT INTO students (student_name, date_of_birth, gender)
VALUES
	('Phoạm Văn Thoái', '2007-08-06', 'Male'),
	('Hứa Sẽ Thương', '2002-10-21', 'Female'),
	('Trưn Cong Suy', '2007-12-27', 'Male'),
	('Vân Vân', '2005-01-29', 'Female'),
	('Diêm Nhất Thống', '2007-07-20', 'Male'),
	('Phí Phương Anh', '2005-03-03', 'Female'),
	('Trần Hay Ho', '2007-01-09', 'Male'),
	('Hồ Xuân Thủy', '2002-08-08', 'Female'),
	('Kim Trọng', '2005-06-06', 'Male'),
	('Kiều Trinh', '2002-04-04', 'Female');
    
INSERT INTO enrollments (student_id, course_id, date, score)
VALUES
	(1, 1, '2026-04-01', 8.5),
	(2, 1, '2026-04-01', 7.0),
	(3, 2, '2026-01-13', 9.0),
	(4, 2, '2026-01-13', 6.5),
	(5, 3, '2026-02-15', 8.0),
	(6, 3, '2026-02-15', 7.5),
	(7, 4, '2026-03-07', 9.2),
	(8, 4, '2026-03-07', 6.8),
	(9, 5, '2026-04-09', 8.7),
	(10, 5, '2026-04-09', 7.9),
	(1, 6, '2026-05-11', NULL), -- chưa thi
	(2, 6, '2026-05-11', NULL),
	(1, 3, '2026-01-02', 8.1),
	(4, 1, '2026-03-14', 7.3),
	(1, 2, '2026-01-15', 8.9);
    
SELECT * FROM teachers;
SELECT * FROM courses;
SELECT * FROM students;
SELECT * FROM enrollments;

-- 1
SELECT t.teacher_name, COUNT(c.course_id) as total_course
FROM teachers t
JOIN courses c on c.teacher_id = t.teacher_id
Group by t.teacher_id;

-- 2
SELECT c.course_name, COUNT(e.enrollment_id) as total_enrolls, c.tuition_fee*COUNT(e.enrollment_id) as total_revenue
FROM courses c
JOIN enrollments e on e.course_id = c.course_id
Group by c.course_id;

-- 3
SELECT s.student_name, COUNT(e.course_id) as total_courses
FROM students s
JOIN enrollments e on e.student_id = s.student_id
Group by s.student_id
HAVING total_courses >= 3;

-- 4
SELECT c.course_id, c.course_name, AVG(e.score) as avg_score
FROM courses c
JOIN enrollments e on e.course_id = c.course_id
WHERE e.score IS NOT NULL
Group by c.course_id
HAVING avg_score < 5.00;