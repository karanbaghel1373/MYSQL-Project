-- ============================================================
--        COLLEGE DATABASE — COMPLETE SQL TUTORIAL
--        Har SQL Topic Step by Step with Syntax
-- ============================================================

-- ================================================================
-- TOPIC 1: DATABASE BANANA (CREATE DATABASE)
-- ================================================================
-- Syntax: CREATE DATABASE database_name;

CREATE DATABASE CollegeDB;

-- Is database ko use karne ke liye:
USE CollegeDB;


-- ================================================================
-- TOPIC 2: TABLES BANANA (CREATE TABLE)
-- ================================================================
-- Syntax:
-- CREATE TABLE table_name (
--     column_name datatype CONSTRAINT,
--     ...
-- );

-- 2.1 Departments Table
CREATE TABLE Departments (
    dept_id     INT PRIMARY KEY AUTO_INCREMENT,
    dept_name   VARCHAR(100) NOT NULL,
    dept_head   VARCHAR(100),
    building    VARCHAR(50),
    budget      DECIMAL(12,2)
);

-- 2.2 Teachers Table
CREATE TABLE Teachers (
    teacher_id   INT PRIMARY KEY AUTO_INCREMENT,
    name         VARCHAR(100) NOT NULL,
    email        VARCHAR(100) UNIQUE,
    phone        VARCHAR(15),
    salary       DECIMAL(10,2),
    dept_id      INT,
    join_date    DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- 2.3 Students Table
CREATE TABLE Students (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    name         VARCHAR(100) NOT NULL,
    email        VARCHAR(100) UNIQUE,
    phone        VARCHAR(15),
    dob          DATE,
    gender       ENUM('Male','Female','Other'),
    dept_id      INT,
    admission_yr INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- 2.4 Courses Table
CREATE TABLE Courses (
    course_id    INT PRIMARY KEY AUTO_INCREMENT,
    course_name  VARCHAR(100) NOT NULL,
    credits      INT CHECK (credits BETWEEN 1 AND 6),
    dept_id      INT,
    teacher_id   INT,
    semester     INT,
    FOREIGN KEY (dept_id)    REFERENCES Departments(dept_id),
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

-- 2.5 Enrollments Table (Student aur Course ka rishta)
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id    INT,
    course_id     INT,
    enroll_date   DATE,
    grade         CHAR(2),
    marks         DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id)  REFERENCES Courses(course_id)
);

-- 2.6 Fees Table
CREATE TABLE Fees (
    fee_id       INT PRIMARY KEY AUTO_INCREMENT,
    student_id   INT,
    amount       DECIMAL(10,2),
    paid_date    DATE,
    due_date     DATE,
    status       ENUM('Paid','Unpaid','Partial') DEFAULT 'Unpaid',
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- 2.7 Library Table
CREATE TABLE Library (
    book_id      INT PRIMARY KEY AUTO_INCREMENT,
    title        VARCHAR(200) NOT NULL,
    author       VARCHAR(100),
    student_id   INT,
    issue_date   DATE,
    return_date  DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);


-- ================================================================
-- TOPIC 3: DATA DAALNA (INSERT INTO)
-- ================================================================
-- Syntax: INSERT INTO table_name (col1, col2, ...) VALUES (val1, val2, ...);

-- 3.1 Departments mein data
INSERT INTO Departments (dept_name, dept_head, building, budget) VALUES
('Computer Science',  'Dr. Sharma',  'Block A', 5000000.00),
('Mathematics',       'Dr. Verma',   'Block B', 3000000.00),
('Physics',           'Dr. Ansari',  'Block C', 2500000.00),
('Commerce',          'Dr. Gupta',   'Block D', 2000000.00),
('English Literature','Dr. Siddiqui','Block E', 1500000.00);

-- 3.2 Teachers mein data
INSERT INTO Teachers (name, email, phone, salary, dept_id, join_date) VALUES
('Prof. Raj Kumar',   'raj@college.edu',    '9876543210', 75000, 1, '2015-06-01'),
('Prof. Priya Mehta', 'priya@college.edu',  '9876543211', 68000, 1, '2017-07-15'),
('Prof. Anil Verma',  'anil@college.edu',   '9876543212', 72000, 2, '2013-04-10'),
('Prof. Sunita Rao',  'sunita@college.edu', '9876543213', 65000, 3, '2019-01-20'),
('Prof. Imran Khan',  'imran@college.edu',  '9876543214', 70000, 4, '2016-08-05');

-- 3.3 Students mein data
INSERT INTO Students (name, email, phone, dob, gender, dept_id, admission_yr) VALUES
('Ali Hassan',     'ali@student.edu',     '9001234567', '2003-05-10', 'Male',   1, 2022),
('Sara Khan',      'sara@student.edu',    '9001234568', '2003-08-22', 'Female', 1, 2022),
('Rahul Sharma',   'rahul@student.edu',   '9001234569', '2002-11-15', 'Male',   2, 2021),
('Priya Patel',    'priya@student.edu',   '9001234570', '2003-02-28', 'Female', 1, 2022),
('Mohd Zaid',      'zaid@student.edu',    '9001234571', '2002-07-19', 'Male',   3, 2021),
('Anjali Singh',   'anjali@student.edu',  '9001234572', '2003-12-05', 'Female', 4, 2022),
('Rohan Gupta',    'rohan@student.edu',   '9001234573', '2001-09-30', 'Male',   2, 2020),
('Fatima Noor',    'fatima@student.edu',  '9001234574', '2003-04-14', 'Female', 1, 2022),
('Amit Yadav',     'amit@student.edu',    '9001234575', '2002-06-25', 'Male',   4, 2021),
('Neha Mishra',    'neha@student.edu',    '9001234576', '2001-01-18', 'Female', 3, 2020);

-- 3.4 Courses mein data
INSERT INTO Courses (course_name, credits, dept_id, teacher_id, semester) VALUES
('Database Management',    4, 1, 1, 3),
('Data Structures',        4, 1, 2, 2),
('Calculus',               3, 2, 3, 1),
('Quantum Physics',        3, 3, 4, 2),
('Business Accounting',    3, 4, 5, 1),
('Python Programming',     4, 1, 1, 1),
('Linear Algebra',         3, 2, 3, 2),
('Financial Management',   3, 4, 5, 3);

-- 3.5 Enrollments mein data
INSERT INTO Enrollments (student_id, course_id, enroll_date, grade, marks) VALUES
(1, 1, '2024-01-10', 'A',  92.5),
(1, 2, '2024-01-10', 'B+', 78.0),
(2, 1, '2024-01-10', 'A+', 96.0),
(2, 6, '2024-01-10', 'A',  88.5),
(3, 3, '2024-01-10', 'B',  72.0),
(4, 1, '2024-01-10', 'A',  90.0),
(4, 6, '2024-01-10', 'B+', 80.5),
(5, 4, '2024-01-10', 'A+', 95.0),
(6, 5, '2024-01-10', 'B',  70.0),
(7, 3, '2024-01-10', 'A',  85.0),
(7, 7, '2024-01-10', 'A+', 97.0),
(8, 1, '2024-01-10', 'B+', 79.5),
(9, 5, '2024-01-10', 'A',  88.0),
(9, 8, '2024-01-10', 'B',  74.0),
(10,4, '2024-01-10', 'A',  91.0);

-- 3.6 Fees mein data
INSERT INTO Fees (student_id, amount, paid_date, due_date, status) VALUES
(1,  50000, '2024-01-05', '2024-01-15', 'Paid'),
(2,  50000, '2024-01-08', '2024-01-15', 'Paid'),
(3,  45000, NULL,         '2024-01-15', 'Unpaid'),
(4,  50000, '2024-01-03', '2024-01-15', 'Paid'),
(5,  45000, '2024-01-12', '2024-01-15', 'Partial'),
(6,  40000, NULL,         '2024-01-15', 'Unpaid'),
(7,  45000, '2024-01-10', '2024-01-15', 'Paid'),
(8,  50000, '2024-01-07', '2024-01-15', 'Paid'),
(9,  40000, NULL,         '2024-01-15', 'Unpaid'),
(10, 45000, '2024-01-14', '2024-01-15', 'Paid');

-- 3.7 Library mein data
INSERT INTO Library (title, author, student_id, issue_date, return_date) VALUES
('Database Systems',       'Ramakrishnan', 1,  '2024-01-15', '2024-02-15'),
('DBMS Concepts',          'Navathe',      2,  '2024-01-20', NULL),
('C++ Programming',        'Stroustrup',   3,  '2024-01-22', '2024-02-10'),
('Discrete Mathematics',   'Rosen',        7,  '2024-02-01', NULL),
('Financial Accounting',   'Maheshwari',   9,  '2024-02-05', '2024-02-28');


-- ================================================================
-- TOPIC 4: DATA DEKHNA (SELECT)
-- ================================================================
-- Syntax: SELECT column(s) FROM table_name;

-- 4.1 Saare students dekhna
SELECT * FROM Students;

-- 4.2 Sirf naam aur email dekhna
SELECT name, email FROM Students;

-- 4.3 Distinct values (repetition hatana)
-- Syntax: SELECT DISTINCT column FROM table;
SELECT DISTINCT gender FROM Students;
SELECT DISTINCT admission_yr FROM Students;


-- ================================================================
-- TOPIC 5: WHERE CLAUSE — FILTERING
-- ================================================================
-- Syntax: SELECT * FROM table WHERE condition;

-- 5.1 CS department ke students
SELECT * FROM Students WHERE dept_id = 1;

-- 5.2 Female students
SELECT * FROM Students WHERE gender = 'Female';

-- 5.3 2022 mein admitted students
SELECT name, admission_yr FROM Students WHERE admission_yr = 2022;

-- 5.4 Multiple conditions — AND / OR / NOT
-- AND: dono conditions true honi chahiye
SELECT * FROM Students WHERE dept_id = 1 AND gender = 'Female';

-- OR: koi ek condition true ho
SELECT * FROM Students WHERE dept_id = 1 OR dept_id = 2;

-- NOT: condition ulti ho jaati hai
SELECT * FROM Students WHERE NOT gender = 'Male';

-- 5.5 Comparison operators: =, !=, <, >, <=, >=
SELECT name, marks FROM Enrollments WHERE marks >= 90;
SELECT name, salary FROM Teachers WHERE salary > 70000;


-- ================================================================
-- TOPIC 6: BETWEEN, IN, LIKE, IS NULL
-- ================================================================

-- 6.1 BETWEEN — range mein
-- Syntax: WHERE column BETWEEN val1 AND val2;
SELECT name, marks FROM Enrollments WHERE marks BETWEEN 75 AND 90;

-- 6.2 IN — list mein se koi ek
-- Syntax: WHERE column IN (val1, val2, ...);
SELECT * FROM Students WHERE dept_id IN (1, 2);
SELECT * FROM Fees WHERE status IN ('Unpaid', 'Partial');

-- 6.3 LIKE — pattern matching
-- % = koi bhi characters, _ = ek character
-- Syntax: WHERE column LIKE 'pattern';
SELECT * FROM Students WHERE name LIKE 'A%';        -- A se shuru
SELECT * FROM Students WHERE name LIKE '%a';        -- a par khatam
SELECT * FROM Students WHERE name LIKE '%Ali%';     -- beech mein Ali
SELECT * FROM Teachers WHERE email LIKE '_a%';      -- dusra letter 'a'

-- 6.4 IS NULL / IS NOT NULL — missing values
-- Syntax: WHERE column IS NULL / IS NOT NULL;
SELECT * FROM Fees WHERE paid_date IS NULL;          -- jo fees nahi di
SELECT * FROM Library WHERE return_date IS NULL;     -- wapas nahi ki kitabein


-- ================================================================
-- TOPIC 7: ORDER BY — SORTING
-- ================================================================
-- Syntax: SELECT * FROM table ORDER BY column ASC/DESC;

-- 7.1 Marks ke hisaab se (upar se neeche — highest first)
SELECT student_id, marks, grade FROM Enrollments ORDER BY marks DESC;

-- 7.2 Students ko naam ke hisaab se alphabetical order mein
SELECT name, dept_id FROM Students ORDER BY name ASC;

-- 7.3 Multiple columns se sort
SELECT name, admission_yr, dept_id FROM Students ORDER BY admission_yr ASC, name ASC;


-- ================================================================
-- TOPIC 8: LIMIT & OFFSET — PAGINATION
-- ================================================================
-- Syntax: SELECT * FROM table LIMIT n OFFSET m;

-- 8.1 Sirf pehle 3 students
SELECT * FROM Students LIMIT 3;

-- 8.2 Top 3 highest scorers
SELECT student_id, marks FROM Enrollments ORDER BY marks DESC LIMIT 3;

-- 8.3 OFFSET — skip karo pehle N rows (pagination ke liye)
SELECT * FROM Students LIMIT 3 OFFSET 3;  -- Page 2 (rows 4,5,6)


-- ================================================================
-- TOPIC 9: AGGREGATE FUNCTIONS
-- ================================================================
-- COUNT, SUM, AVG, MAX, MIN

-- Syntax: SELECT FUNCTION(column) FROM table;

-- 9.1 COUNT — kitne records hain
SELECT COUNT(*) AS total_students FROM Students;
SELECT COUNT(*) AS total_courses FROM Courses;

-- 9.2 SUM — total
SELECT SUM(amount) AS total_fees_collected FROM Fees WHERE status = 'Paid';

-- 9.3 AVG — average
SELECT AVG(marks) AS average_marks FROM Enrollments;
SELECT AVG(salary) AS avg_teacher_salary FROM Teachers;

-- 9.4 MAX / MIN — sabse zyada / kam
SELECT MAX(marks) AS highest_marks FROM Enrollments;
SELECT MIN(marks) AS lowest_marks FROM Enrollments;
SELECT MAX(salary) AS highest_salary, MIN(salary) AS lowest_salary FROM Teachers;


-- ================================================================
-- TOPIC 10: GROUP BY — GROUP KARNA
-- ================================================================
-- Syntax: SELECT column, AGG_FUNC(col) FROM table GROUP BY column;

-- 10.1 Department ke hisaab se student count
SELECT dept_id, COUNT(*) AS student_count
FROM Students
GROUP BY dept_id;

-- 10.2 Har course mein average marks
SELECT course_id, AVG(marks) AS avg_marks, COUNT(*) AS enrolled
FROM Enrollments
GROUP BY course_id;

-- 10.3 Gender ke hisaab se count
SELECT gender, COUNT(*) AS count
FROM Students
GROUP BY gender;

-- 10.4 Fees status ke hisaab se total amount
SELECT status, SUM(amount) AS total, COUNT(*) AS count
FROM Fees
GROUP BY status;


-- ================================================================
-- TOPIC 11: HAVING — GROUP BY KE BAAD FILTER
-- ================================================================
-- Note: WHERE aggregate functions ke saath kaam nahi karta
-- HAVING use hota hai GROUP BY ke baad filtering ke liye
-- Syntax: GROUP BY column HAVING condition;

-- 11.1 Sirf wo courses jisme average marks 85 se zyada
SELECT course_id, AVG(marks) AS avg_marks
FROM Enrollments
GROUP BY course_id
HAVING AVG(marks) > 85;

-- 11.2 Wo departments jisme 2 se zyada students hain
SELECT dept_id, COUNT(*) AS count
FROM Students
GROUP BY dept_id
HAVING COUNT(*) > 2;

-- 11.3 Teachers jinka combined salary 130000 se zyada hai per department
SELECT dept_id, SUM(salary) AS total_salary
FROM Teachers
GROUP BY dept_id
HAVING SUM(salary) > 130000;


-- ================================================================
-- TOPIC 12: JOINS — TABLES KO JODNA
-- ================================================================

-- 12.1 INNER JOIN — sirf matching records
-- Syntax: SELECT cols FROM t1 INNER JOIN t2 ON t1.col = t2.col;

-- Students ke saath unka department naam
SELECT s.name, s.admission_yr, d.dept_name
FROM Students s
INNER JOIN Departments d ON s.dept_id = d.dept_id;

-- 12.2 LEFT JOIN — left table ke saare records + matching right table records
-- Syntax: SELECT cols FROM t1 LEFT JOIN t2 ON t1.col = t2.col;

-- Saare students + unki fees (chahe fees ho ya na ho)
SELECT s.name, f.amount, f.status
FROM Students s
LEFT JOIN Fees f ON s.student_id = f.student_id;

-- 12.3 RIGHT JOIN — right table ke saare records + matching left table records
-- Syntax: SELECT cols FROM t1 RIGHT JOIN t2 ON t1.col = t2.col;

-- Saare courses + unke teachers (chahe teacher assign ho ya na ho)
SELECT c.course_name, t.name AS teacher_name
FROM Teachers t
RIGHT JOIN Courses c ON t.teacher_id = c.teacher_id;

-- 12.4 Multiple JOINs — 3 ya zyada tables
-- Students + unka course + department sab ek saath
SELECT
    s.name           AS student_name,
    d.dept_name,
    c.course_name,
    e.marks,
    e.grade
FROM Students s
INNER JOIN Departments d  ON s.dept_id   = d.dept_id
INNER JOIN Enrollments e  ON s.student_id = e.student_id
INNER JOIN Courses c      ON e.course_id  = c.course_id
ORDER BY s.name;

-- 12.5 SELF JOIN — ek table khud se join
-- (Yahan example ke liye teachers table use karte hain)
SELECT t1.name AS teacher, t2.name AS colleague
FROM Teachers t1
JOIN Teachers t2 ON t1.dept_id = t2.dept_id
WHERE t1.teacher_id != t2.teacher_id;


-- ================================================================
-- TOPIC 13: SUBQUERIES (NESTED QUERIES)
-- ================================================================
-- Query ke andar query
-- Syntax: SELECT * FROM t WHERE col = (SELECT col FROM t2 WHERE ...);

-- 13.1 Highest marks wale student ka naam
SELECT name FROM Students
WHERE student_id = (
    SELECT student_id FROM Enrollments
    ORDER BY marks DESC LIMIT 1
);

-- 13.2 Average se zyada marks wale students
SELECT student_id, marks FROM Enrollments
WHERE marks > (SELECT AVG(marks) FROM Enrollments);

-- 13.3 IN ke saath subquery — CS students ke courses
SELECT course_name FROM Courses
WHERE dept_id = (SELECT dept_id FROM Departments WHERE dept_name = 'Computer Science');

-- 13.4 EXISTS — check karo koi record exist karta hai ya nahi
SELECT name FROM Students s
WHERE EXISTS (
    SELECT 1 FROM Fees f
    WHERE f.student_id = s.student_id AND f.status = 'Unpaid'
);

-- 13.5 Correlated Subquery — har student ke liye unka department average se compare
SELECT s.name, e.marks,
       (SELECT AVG(marks) FROM Enrollments e2
        JOIN Students s2 ON e2.student_id = s2.student_id
        WHERE s2.dept_id = s.dept_id) AS dept_avg
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id;


-- ================================================================
-- TOPIC 14: VIEWS — VIRTUAL TABLE BANANA
-- ================================================================
-- Syntax: CREATE VIEW view_name AS SELECT ...;

-- 14.1 Student result view
CREATE VIEW StudentResults AS
SELECT
    s.student_id,
    s.name AS student_name,
    d.dept_name,
    c.course_name,
    e.marks,
    e.grade
FROM Students s
JOIN Departments d  ON s.dept_id    = d.dept_id
JOIN Enrollments e  ON s.student_id = e.student_id
JOIN Courses c      ON e.course_id  = c.course_id;

-- View use karna
SELECT * FROM StudentResults WHERE grade = 'A+';

-- 14.2 Unpaid fees view
CREATE VIEW UnpaidFees AS
SELECT s.name, s.email, f.amount, f.due_date, f.status
FROM Students s
JOIN Fees f ON s.student_id = f.student_id
WHERE f.status IN ('Unpaid', 'Partial');

-- View use karna
SELECT * FROM UnpaidFees;

-- View delete karna
-- DROP VIEW view_name;
DROP VIEW UnpaidFees;


-- ================================================================
-- TOPIC 15: STORED PROCEDURES
-- ================================================================
-- Syntax:
-- DELIMITER $$
-- CREATE PROCEDURE proc_name(parameters)
-- BEGIN
--     SQL statements;
-- END$$
-- DELIMITER ;

-- 15.1 Student details dikhane ki procedure
DELIMITER $$
CREATE PROCEDURE GetStudentDetails(IN p_student_id INT)
BEGIN
    SELECT s.name, d.dept_name, s.admission_yr, s.gender
    FROM Students s
    JOIN Departments d ON s.dept_id = d.dept_id
    WHERE s.student_id = p_student_id;
END$$
DELIMITER ;

-- Procedure call karna
CALL GetStudentDetails(1);
CALL GetStudentDetails(5);

-- 15.2 Department ka report nikalne ki procedure
DELIMITER $$
CREATE PROCEDURE DeptReport(IN p_dept_name VARCHAR(100))
BEGIN
    SELECT
        s.name,
        COUNT(e.enrollment_id) AS courses_enrolled,
        AVG(e.marks) AS avg_marks
    FROM Students s
    JOIN Departments d  ON s.dept_id    = d.dept_id
    LEFT JOIN Enrollments e ON s.student_id = e.student_id
    WHERE d.dept_name = p_dept_name
    GROUP BY s.student_id, s.name;
END$$
DELIMITER ;

CALL DeptReport('Computer Science');


-- ================================================================
-- TOPIC 16: FUNCTIONS
-- ================================================================
-- Syntax:
-- CREATE FUNCTION func_name(params) RETURNS datatype
-- BEGIN
--     RETURN value;
-- END;

DELIMITER $$
CREATE FUNCTION GetGrade(p_marks DECIMAL(5,2))
RETURNS VARCHAR(3) DETERMINISTIC
BEGIN
    DECLARE v_grade VARCHAR(3);
    IF    p_marks >= 90 THEN SET v_grade = 'A+';
    ELSEIF p_marks >= 80 THEN SET v_grade = 'A';
    ELSEIF p_marks >= 70 THEN SET v_grade = 'B+';
    ELSEIF p_marks >= 60 THEN SET v_grade = 'B';
    ELSEIF p_marks >= 50 THEN SET v_grade = 'C';
    ELSE                       SET v_grade = 'F';
    END IF;
    RETURN v_grade;
END$$
DELIMITER ;

-- Function use karna
SELECT student_id, marks, GetGrade(marks) AS calculated_grade
FROM Enrollments;


-- ================================================================
-- TOPIC 17: TRIGGERS
-- ================================================================
-- Jab koi event ho toh automatically kuch karo
-- Syntax:
-- CREATE TRIGGER trigger_name
-- BEFORE/AFTER INSERT/UPDATE/DELETE ON table
-- FOR EACH ROW BEGIN ... END;

-- 17.1 Fee table mein insert hone par log karna
CREATE TABLE FeeLog (
    log_id    INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    action    VARCHAR(20),
    log_time  DATETIME
);

DELIMITER $$
CREATE TRIGGER AfterFeeInsert
AFTER INSERT ON Fees
FOR EACH ROW
BEGIN
    INSERT INTO FeeLog (student_id, action, log_time)
    VALUES (NEW.student_id, 'FEE_ADDED', NOW());
END$$
DELIMITER ;

-- 17.2 Marks update hone par check karo (80 se upar hona chahiye exam mein)
DELIMITER $$
CREATE TRIGGER BeforeMarksUpdate
BEFORE UPDATE ON Enrollments
FOR EACH ROW
BEGIN
    IF NEW.marks < 0 OR NEW.marks > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Marks 0 se 100 ke beech hone chahiye!';
    END IF;
END$$
DELIMITER ;


-- ================================================================
-- TOPIC 18: INDEXES — QUERY FAST KARNA
-- ================================================================
-- Syntax: CREATE INDEX index_name ON table_name(column);

-- 18.1 Students ke naam par index
CREATE INDEX idx_student_name ON Students(name);

-- 18.2 Email par unique index (pehle se PRIMARY mein hai, yeh example ke liye)
CREATE INDEX idx_enroll_marks ON Enrollments(marks);

-- 18.3 Composite index (do columns par)
CREATE INDEX idx_dept_gender ON Students(dept_id, gender);

-- Index dekhna
SHOW INDEX FROM Students;

-- Index hatana
DROP INDEX idx_dept_gender ON Students;


-- ================================================================
-- TOPIC 19: TRANSACTIONS
-- ================================================================
-- Ek se zyada operations ek saath karo — ya saare hoon ya koi nahi
-- Syntax: START TRANSACTION; ... COMMIT; / ROLLBACK;

-- 19.1 Student enroll karna + fee add karna — ek transaction mein
START TRANSACTION;

    INSERT INTO Enrollments (student_id, course_id, enroll_date, marks)
    VALUES (10, 6, CURDATE(), NULL);

    INSERT INTO Fees (student_id, amount, due_date, status)
    VALUES (10, 50000, DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Unpaid');

COMMIT;  -- Dono save honge

-- 19.2 Galti hone par ROLLBACK
START TRANSACTION;

    UPDATE Fees SET amount = 0 WHERE student_id = 1;  -- Galti se!

ROLLBACK;  -- Sab wapas pehle jaisa ho gaya


-- ================================================================
-- TOPIC 20: UPDATE — DATA BADALNA
-- ================================================================
-- Syntax: UPDATE table SET col=val WHERE condition;

-- 20.1 Ali ke marks update karo
UPDATE Enrollments SET marks = 95, grade = 'A+'
WHERE student_id = 1 AND course_id = 1;

-- 20.2 Saare CS teachers ki salary 10% badhao
UPDATE Teachers SET salary = salary * 1.10
WHERE dept_id = (SELECT dept_id FROM Departments WHERE dept_name = 'Computer Science');

-- 20.3 Fees jo due date nikal gayi unhe 'Unpaid' mark karo
UPDATE Fees SET status = 'Unpaid'
WHERE due_date < CURDATE() AND status != 'Paid';


-- ================================================================
-- TOPIC 21: DELETE — DATA HATANA
-- ================================================================
-- Syntax: DELETE FROM table WHERE condition;

-- 21.1 Ek specific enrollment delete karo
DELETE FROM Enrollments WHERE enrollment_id = 15;

-- 21.2 Wo library records jo wapas aa gayi
DELETE FROM Library WHERE return_date IS NOT NULL;

-- 21.3 TRUNCATE — saari data hatao (structure bachao)
-- TRUNCATE TABLE FeeLog;  -- (Careful! Undo nahi hota)


-- ================================================================
-- TOPIC 22: ALTER TABLE — TABLE MEIN BADLAV
-- ================================================================
-- Syntax: ALTER TABLE table_name ADD/MODIFY/DROP COLUMN ...;

-- 22.1 Naya column add karna
ALTER TABLE Students ADD COLUMN address TEXT;
ALTER TABLE Students ADD COLUMN cgpa DECIMAL(3,2) DEFAULT 0.00;

-- 22.2 Column ka datatype badalna
ALTER TABLE Students MODIFY COLUMN phone VARCHAR(20);

-- 22.3 Column ka naam badalna
ALTER TABLE Students RENAME COLUMN address TO full_address;

-- 22.4 Column delete karna
ALTER TABLE Students DROP COLUMN full_address;

-- 22.5 Nai constraint add karna
ALTER TABLE Students ADD CONSTRAINT chk_cgpa CHECK (cgpa BETWEEN 0 AND 10);


-- ================================================================
-- TOPIC 23: STRING FUNCTIONS
-- ================================================================

-- UPPER, LOWER — case change
SELECT UPPER(name) AS upper_name, LOWER(email) AS lower_email FROM Students;

-- LENGTH — characters count
SELECT name, LENGTH(name) AS name_length FROM Students;

-- CONCAT — strings jodna
SELECT CONCAT(name, ' (', dept_id, ')') AS student_info FROM Students;

-- SUBSTRING — part nikalna
SELECT SUBSTRING(email, 1, 5) AS short_email FROM Students;

-- TRIM — spaces hatana
SELECT TRIM('  Ali Hassan  ') AS clean_name;

-- REPLACE — word badalna
SELECT REPLACE(email, '@student.edu', '@alumni.edu') AS new_email FROM Students;


-- ================================================================
-- TOPIC 24: DATE FUNCTIONS
-- ================================================================

-- Current date/time
SELECT NOW() AS current_datetime, CURDATE() AS today, CURTIME() AS time_now;

-- Age calculate karna
SELECT name, dob, TIMESTAMPDIFF(YEAR, dob, CURDATE()) AS age FROM Students;

-- Months since admission
SELECT name, admission_yr,
       (YEAR(CURDATE()) - admission_yr) AS years_in_college
FROM Students;

-- Date add karna
SELECT due_date, DATE_ADD(due_date, INTERVAL 15 DAY) AS extended_due FROM Fees;

-- DATEDIFF
SELECT title, issue_date, return_date,
       DATEDIFF(return_date, issue_date) AS days_kept
FROM Library WHERE return_date IS NOT NULL;


-- ================================================================
-- TOPIC 25: CASE STATEMENT — CONDITIONAL LOGIC
-- ================================================================
-- Syntax: CASE WHEN condition THEN val ELSE val END

-- 25.1 Marks ke hisaab se grade category
SELECT
    student_id,
    marks,
    CASE
        WHEN marks >= 90 THEN 'Distinction'
        WHEN marks >= 75 THEN 'First Class'
        WHEN marks >= 60 THEN 'Second Class'
        WHEN marks >= 50 THEN 'Pass'
        ELSE 'Fail'
    END AS result_category
FROM Enrollments;

-- 25.2 Fees status ke hisaab se message
SELECT
    s.name,
    f.amount,
    CASE f.status
        WHEN 'Paid'    THEN 'Fees jama ho gayi'
        WHEN 'Unpaid'  THEN 'Fees baki hai!'
        WHEN 'Partial' THEN 'Adhuri fees jama hai'
    END AS fee_message
FROM Students s
JOIN Fees f ON s.student_id = f.student_id;


-- ================================================================
-- TOPIC 26: WINDOW FUNCTIONS
-- ================================================================
-- Advanced: RANK, ROW_NUMBER, DENSE_RANK, LAG, LEAD

-- 26.1 Marks ke hisaab se rank dena
SELECT
    student_id,
    course_id,
    marks,
    RANK()       OVER (ORDER BY marks DESC) AS rank_overall,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS dense_rank,
    ROW_NUMBER() OVER (ORDER BY marks DESC) AS row_num
FROM Enrollments;

-- 26.2 Har course mein rank (PARTITION BY)
SELECT
    student_id,
    course_id,
    marks,
    RANK() OVER (PARTITION BY course_id ORDER BY marks DESC) AS rank_in_course
FROM Enrollments;

-- 26.3 Running total
SELECT
    fee_id,
    student_id,
    amount,
    SUM(amount) OVER (ORDER BY fee_id) AS running_total
FROM Fees WHERE status = 'Paid';


-- ================================================================
-- TOPIC 27: USEFUL REPORTING QUERIES (REAL WORLD USE)
-- ================================================================

-- 27.1 Complete topper list with details
SELECT
    s.name,
    d.dept_name,
    MAX(e.marks) AS highest_marks,
    e.grade
FROM Students s
JOIN Departments d  ON s.dept_id    = d.dept_id
JOIN Enrollments e  ON s.student_id = e.student_id
GROUP BY s.student_id, s.name, d.dept_name, e.grade
ORDER BY highest_marks DESC LIMIT 5;

-- 27.2 Department-wise performance report
SELECT
    d.dept_name,
    COUNT(DISTINCT s.student_id)  AS total_students,
    COUNT(e.enrollment_id)        AS total_enrollments,
    ROUND(AVG(e.marks), 2)        AS avg_marks,
    MAX(e.marks)                  AS top_marks
FROM Departments d
LEFT JOIN Students s    ON d.dept_id    = s.dept_id
LEFT JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY d.dept_id, d.dept_name
ORDER BY avg_marks DESC;

-- 27.3 Students jinki library book abhi wapas nahi aayi
SELECT s.name, s.email, l.title, l.issue_date,
       DATEDIFF(CURDATE(), l.issue_date) AS days_overdue
FROM Students s
JOIN Library l ON s.student_id = l.student_id
WHERE l.return_date IS NULL
ORDER BY days_overdue DESC;

-- 27.4 Fees collection summary
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN status='Paid'    THEN amount ELSE 0 END) AS paid_amount,
    SUM(CASE WHEN status='Unpaid'  THEN amount ELSE 0 END) AS unpaid_amount,
    SUM(CASE WHEN status='Partial' THEN amount ELSE 0 END) AS partial_amount,
    SUM(amount) AS total_amount
FROM Fees;


-- ================================================================
-- TOPIC 28: DROP — DELETE KARNA (CAREFUL!)
-- ================================================================
-- Syntax: DROP TABLE table_name;  /  DROP DATABASE db_name;

-- Table hatana (pehle dependent tables hatao)
DROP TABLE IF EXISTS FeeLog;
DROP TABLE IF EXISTS Library;
DROP TABLE IF EXISTS Fees;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS Departments;

-- Poora database hatana
-- DROP DATABASE CollegeDB;  -- (Bahut careful rahein!)

-- ============================================================
-- THE END — COLLEGE DATABASE COMPLETE SQL TUTORIAL
-- Saare topics cover ho gaye:
-- CREATE DATABASE, CREATE TABLE, INSERT, SELECT, WHERE,
-- BETWEEN/IN/LIKE/NULL, ORDER BY, LIMIT, GROUP BY, HAVING,
-- JOINS (INNER/LEFT/RIGHT/SELF), SUBQUERIES, VIEWS,
-- STORED PROCEDURES, FUNCTIONS, TRIGGERS, INDEXES,
-- TRANSACTIONS, UPDATE, DELETE, ALTER, STRING FUNCTIONS,
-- DATE FUNCTIONS, CASE, WINDOW FUNCTIONS
-- ============================================================
