-- Create Database 
create database myresultdb;
use myresultdb;

-- Create the Tables
CREATE TABLE lecturer (
    lect_id INT PRIMARY KEY,
    lect_lname VARCHAR(100) NOT NULL,
    lect_fname VARCHAR(100) NOT NULL,
    dept VARCHAR(100) NOT NULL
);

CREATE TABLE student (
    stu_id INT PRIMARY KEY,
    stu_lname VARCHAR(100) NOT NULL,
    stu_fname VARCHAR(100) NOT NULL,
    stu_gender VARCHAR(10) NOT NULL,
    stu_dob DATE NOT NULL,
    stu_programme VARCHAR(100) NOT NULL,
    stu_level INT NOT NULL
);

CREATE TABLE course (
    crs_id INT PRIMARY KEY,
    crs_code VARCHAR(10) UNIQUE NOT NULL,
    crs_title VARCHAR(100) NOT NULL,
    crs_credit INT NOT NULL,
    lect_id INT NOT NULL,

    FOREIGN KEY (lect_id) REFERENCES lecturer(lect_id)
);

CREATE TABLE enrolment (
    enr_id INT PRIMARY KEY,
    stu_id INT NOT NULL,
    crs_id INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    academic_year VARCHAR(20) NOT NULL,

    FOREIGN KEY (stu_id) REFERENCES student(stu_id),
    FOREIGN KEY (crs_id) REFERENCES course(crs_id),

    UNIQUE (stu_id, crs_id, semester, academic_year)
);

CREATE TABLE result (
    res_id INT PRIMARY KEY,
    enr_id INT NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    grade CHAR(2),

    FOREIGN KEY (enr_id) REFERENCES enrolment(enr_id),

    CHECK (score >= 0 AND score <= 100)
);

 -- Insert Sample Data
 INSERT INTO lecturer VALUES
(1, 'Mensah', 'Kwame', 'Information Technology'),
(2, 'Owusu', 'Akua', 'Computer Science');

INSERT INTO student VALUES
(1, 'Yeboah', 'Dickson', 'Male', '2002-05-12', 'BSc Information Technology', 300),
(2, 'Asante', 'Ama', 'Female', '2003-08-20', 'BSc Information Technology', 300);

INSERT INTO course VALUES
(1, 'DBD301', 'Database Development', 3, 1),
(2, 'WEB302', 'Web Development', 3, 2);

INSERT INTO enrolment VALUES
(1, 1, 1, 'Semester 1', '2025/2026'),
(2, 1, 2, 'Semester 1', '2025/2026'),
(3, 2, 1, 'Semester 1', '2025/2026');

INSERT INTO result VALUES
(1, 1, 78.50, 'A'),
(2, 2, 68.00, 'B'),
(3, 3, 55.00, 'C');

-- Display Student Results
SELECT 
    s.stu_id,
    CONCAT(s.stu_fname, ' ', s.stu_lname) AS student_name,
    c.crs_code,
    c.crs_title,
    e.semester,
    e.academic_year,
    r.score,
    r.grade
FROM result r
JOIN enrolment e ON r.enr_id = e.enr_id
JOIN student s ON e.stu_id = s.stu_id
JOIN course c ON e.crs_id = c.crs_id; 