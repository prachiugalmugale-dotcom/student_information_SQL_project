CREATE DATABASE student;
USE student;

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    duration VARCHAR(20),
    fees INT
);

INSERT INTO courses VALUES
(1,'BCA','3 Years',30000),
(2,'BCS','3 Years',35000),
(3,'BBA','3 Years',40000),
(4,'BCom','3 Years',25000),
(5,'BSc IT','3 Years',45000),
(6,'BA','3 Years',20000),
(7,'BSc','3 Years',28000),
(8,'BMS','3 Years',38000),
(9,'BTech','4 Years',80000),
(10,'MCA','2 Years',60000),
(11,'MBA','2 Years',90000),
(12,'MCom','2 Years',40000),
(13,'MSc IT','2 Years',55000),
(14,'MA','2 Years',30000),
(15,'MSc','2 Years',45000),
(16,'BPharm','4 Years',70000),
(17,'DPharm','2 Years',40000),
(18,'BEd','2 Years',35000),
(19,'LLB','3 Years',50000),
(20,'BAF','3 Years',32000),
(21,'BBI','3 Years',33000),
(22,'BFM','3 Years',34000),
(23,'BSc CS','3 Years',42000),
(24,'BSc Maths','3 Years',30000),
(25,'BSc Physics','3 Years',31000),
(26,'BSc Chemistry','3 Years',32000),
(27,'BSc Biology','3 Years',33000),
(28,'BSc Statistics','3 Years',34000),
(29,'BTech IT','4 Years',85000),
(30,'BTech CS','4 Years',90000),
(31,'BTech AI','4 Years',95000),
(32,'BTech Data Science','4 Years',95000),
(33,'MTech','2 Years',80000),
(34,'PGDCA','1 Year',25000),
(35,'Diploma CS','3 Years',40000),
(36,'Diploma IT','3 Years',42000),
(37,'Diploma Mechanical','3 Years',45000),
(38,'Diploma Civil','3 Years',43000),
(39,'Diploma Electrical','3 Years',44000),
(40,'BDes','4 Years',70000),
(41,'BArch','5 Years',100000),
(42,'BHM','3 Years',50000),
(43,'BTTM','3 Years',45000),
(44,'BSc Nursing','4 Years',65000),
(45,'GNM','3 Years',55000),
(46,'BPT','4 Years',70000),
(47,'BOT','4 Years',68000),
(48,'BASLP','4 Years',60000),
(49,'BCA Science','3 Years',40000),
(50,'BSc Data Science','3 Years',50000);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    course_id INT,
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);
INSERT INTO students VALUES

(101,'Rahul','rahul@gmail.com','Mumbai',1),
(102,'Priya','priya@gmail.com','Thane',2),
(103,'Amit','amit@gmail.com','Kalyan',3),
(104,'Sneha','sneha@gmail.com','Dombivli',4),
(105,'Rohit','rohit@gmail.com','Mumbai',5),
(106,'Neha','neha@gmail.com','Pune',6),
(107,'Akash','akash@gmail.com','Nashik',7),
(108,'Pooja','pooja@gmail.com','Thane',8),
(109,'Karan','karan@gmail.com','Mumbai',9),
(110,'Anjali','anjali@gmail.com','Pune',10),
(111,'Vikas','vikas@gmail.com','Nagpur',11),
(112,'Riya','riya@gmail.com','Kalyan',12),
(113,'Sagar','sagar@gmail.com','Mumbai',13),
(114,'Komal','komal@gmail.com','Thane',14),
(115,'Nikhil','nikhil@gmail.com','Pune',15),
(116,'Aarti','aarti@gmail.com','Nashik',16),
(117,'Manish','manish@gmail.com','Mumbai',17),
(118,'Kavita','kavita@gmail.com','Kalyan',18),
(119,'Varun','varun@gmail.com','Pune',19),
(120,'Snehal','snehal@gmail.com','Thane',20),
(121,'Ajay','ajay@gmail.com','Mumbai',21),
(122,'Swati','swati@gmail.com','Pune',22),
(123,'Omkar','omkar@gmail.com','Kalyan',23),
(124,'Mansi','mansi@gmail.com','Nashik',24),
(125,'Pratik','pratik@gmail.com','Mumbai',25),
(126,'Isha','isha@gmail.com','Thane',26),
(127,'Aditya','aditya@gmail.com','Pune',27),
(128,'Kajal','kajal@gmail.com','Kalyan',28),
(129,'Harsh','harsh@gmail.com','Mumbai',29),
(130,'Meera','meera@gmail.com','Nashik',30),
(131,'Rohan','rohan@gmail.com','Pune',31),
(132,'Tanvi','tanvi@gmail.com','Thane',32),
(133,'Shubham','shubham@gmail.com','Mumbai',33),
(134,'Gauri','gauri@gmail.com','Kalyan',34),
(135,'Yash','yash@gmail.com','Pune',35),
(136,'Sakshi','sakshi@gmail.com','Nashik',36),
(137,'Akshay','akshay@gmail.com','Mumbai',37),
(138,'Pallavi','pallavi@gmail.com','Thane',38),
(139,'Mayur','mayur@gmail.com','Pune',39),
(140,'Nikita','nikita@gmail.com','Kalyan',40),
(141,'Suraj','suraj@gmail.com','Mumbai',41),
(142,'Divya','divya@gmail.com','Nashik',42),
(143,'Abhishek','abhishek@gmail.com','Pune',43),
(144,'Rutuja','rutuja@gmail.com','Thane',44),
(145,'Kunal','kunal@gmail.com','Mumbai',45),
(146,'Priti','priti@gmail.com','Kalyan',46),
(147,'Siddharth','siddharth@gmail.com','Pune',47),
(148,'Aishwarya','aishwarya@gmail.com','Nashik',48),
(149,'Tejas','tejas@gmail.com','Mumbai',49),
(150,'Manasi','manasi@gmail.com','Thane',50);

CREATE TABLE fees (
    fee_id INT PRIMARY KEY,
    student_id INT,
    amount INT,
    payment_status VARCHAR(20),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

INSERT INTO fees VALUES
(1,101,30000,'Paid'),
(2,102,20000,'Pending'),
(3,103,40000,'Paid'),
(4,104,15000,'Pending'),
(5,105,45000,'Paid'),
(6,106,20000,'Paid'),
(7,107,28000,'Pending'),
(8,108,38000,'Paid'),
(9,109,80000,'Pending'),
(10,110,60000,'Paid'),
(11,111,90000,'Paid'),
(12,112,40000,'Pending'),
(13,113,55000,'Paid'),
(14,114,30000,'Paid'),
(15,115,45000,'Pending'),
(16,116,70000,'Paid'),
(17,117,40000,'Pending'),
(18,118,35000,'Paid'),
(19,119,50000,'Paid'),
(20,120,32000,'Pending'),
(21,121,33000,'Paid'),
(22,122,34000,'Pending'),
(23,123,42000,'Paid'),
(24,124,30000,'Paid'),
(25,125,31000,'Pending'),
(26,126,32000,'Paid'),
(27,127,33000,'Paid'),
(28,128,34000,'Pending'),
(29,129,85000,'Paid'),
(30,130,90000,'Pending'),
(31,131,95000,'Paid'),
(32,132,95000,'Paid'),
(33,133,80000,'Pending'),
(34,134,25000,'Paid'),
(35,135,40000,'Paid'),
(36,136,42000,'Pending'),
(37,137,45000,'Paid'),
(38,138,43000,'Paid'),
(39,139,44000,'Pending'),
(40,140,70000,'Paid'),
(41,141,100000,'Pending'),
(42,142,50000,'Paid'),
(43,143,45000,'Paid'),
(44,144,65000,'Pending'),
(45,145,55000,'Paid'),
(46,146,70000,'Paid'),
(47,147,68000,'Pending'),
(48,148,60000,'Paid'),
(49,149,40000,'Paid'),
(50,150,50000,'Pending');

CREATE TABLE marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

INSERT INTO marks VALUES
(1,101,'SQL',85),
(2,102,'Python',78),
(3,103,'Java',90),
(4,104,'SQL',88),
(5,105,'Python',75),
(6,106,'English',82),
(7,107,'Maths',69),
(8,108,'Java',91),
(9,109,'SQL',76),
(10,110,'Python',89),
(11,111,'Java',80),
(12,112,'SQL',72),
(13,113,'Python',95),
(14,114,'English',84),
(15,115,'Maths',77),
(16,116,'SQL',86),
(17,117,'Java',73),
(18,118,'Python',92),
(19,119,'English',81),
(20,120,'Maths',68),
(21,121,'SQL',90),
(22,122,'Python',79),
(23,123,'Java',85),
(24,124,'English',88),
(25,125,'Maths',74),
(26,126,'SQL',93),
(27,127,'Python',82),
(28,128,'Java',76),
(29,129,'English',89),
(30,130,'Maths',91),
(31,131,'SQL',78),
(32,132,'Python',87),
(33,133,'Java',94),
(34,134,'English',71),
(35,135,'Maths',83),
(36,136,'SQL',80),
(37,137,'Python',90),
(38,138,'Java',75),
(39,139,'English',86),
(40,140,'Maths',92),
(41,141,'SQL',84),
(42,142,'Python',77),
(43,143,'Java',89),
(44,144,'English',95),
(45,145,'Maths',70),
(46,146,'SQL',88),
(47,147,'Python',81),
(48,148,'Java',93),
(49,149,'English',79),
(50,150,'Maths',85);
SELECT * FROM courses;
SELECT * FROM students;
SELECT *FROM fees;
SELECT * FROM marks;

SELECT student_name, city
FROM students;

SELECT * FROM students
WHERE city = 'Mumbai';

SELECT * FROM marks
WHERE marks > 80;

SELECT * FROM students
ORDER BY student_name ASC;

SELECT COUNT(*) AS total_students
FROM students;

UPDATE students
SET city = 'Mumbai'
WHERE student_id = 102;
DELETE FROM marks
WHERE student_id = 105;
DELETE FROM fees
WHERE student_id = 105;
DELETE FROM students
WHERE student_id = 105;

SELECT s.student_name,c.course_name,c.duration
FROM students s INNER JOIN courses c
ON s.course_id = c.course_id;

SELECT  s.student_name, f.amount, f.payment_status
FROM students s INNER JOIN fees f 
ON s.student_id = f.student_id 

SELECT s.student_name,c.course_name,m.subject,m.marks
FROM students s INNER JOIN courses c
ON s.course_id = c.course_id INNER JOIN marks m
ON s.student_id = m.student_id;

SELECT c.course_name,COUNT(s.student_id) AS total_students 
FROM courses c LEFT JOIN students s
ON c.course_id = s.course_id
GROUP BY c.course_name;

use student;
SELECT AVG(marks) AS average_marks
FROM marks;

SELECT Student_id,Marks,ROW_NUMBER() OVER (ORDER BY Marks DESC) AS RowNum
FROM Marks;

SELECT Student_id,Marks,RANK() OVER (ORDER BY Marks DESC) AS StudentRank
FROM Marks;

SELECT Student_id,Marks,DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRank
FROM Marks;

SELECT Student_id,student_name,Marks,
RANK() OVER (PARTITION BY student_name ORDER BY Marks DESC) AS CourseRank
FROM Marks;

SELECT Student_id,Marks,
AVG(Marks) OVER () AS AverageMarks
FROM Marks;

SELECT Student_id,Marks,
MAX(Marks) OVER () AS HighestMarks
FROM Marks;

SELECT Student_id,Marks,
SUM(Marks) OVER (ORDER BY Student_id) AS TotalMarks
FROM Marks;



SELECT student_name FROM Students WHERE Student_id
IN (SELECT student_id FROM Marks WHERE Marks > (SELECT AVG(Marks) FROM Marks));

SELECT student_name FROM Students WHERE Student_id IN
(SELECT student_id FROM Marks WHERE Marks = (SELECT MAX(Marks) FROM Marks));

SELECT course_name, Fees
FROM Courses WHERE Fees > (SELECT AVG(Fees) FROM Courses);

SELECT student_name FROM students
WHERE student_id IN
(SELECT student_id FROM Marks WHERE Marks > 80);

SELECT student_name FROM Students WHERE student_id IN
(SELECT student_id FROM Marks WHERE Marks >(SELECT Marks FROM Marks WHERE student_id =
(SELECT student_id FROM Students WHERE student_name= 'Rahul')));


SELECT DISTINCT s.student_name
FROM students s
INNER JOIN marks m
ON s.student_id = m.student_id
WHERE m.marks >
(
    SELECT MAX(m2.marks)
    FROM marks m2
    INNER JOIN students s2
    ON m2.student_id = s2.student_id
    WHERE s2.student_name = 'Amit'
);

SELECT s.student_id, s.student_name, m.marks
FROM students s
INNER JOIN marks m
ON s.student_id = m.student_id
WHERE s.student_name = 'Rahul';

SELECT *
FROM marks
WHERE marks > ALL
(
    SELECT marks
    FROM marks
    WHERE course_name = 101
);

SELECT *
FROM marks
WHERE marks < ALL
(
    SELECT marks
    FROM marks
    WHERE course_id = 102
);




