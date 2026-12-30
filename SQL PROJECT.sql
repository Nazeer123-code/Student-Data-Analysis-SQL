
CREATE DATABASE dec_project;

USE dec_project;
SELECT * FROM student_data;
 


 
 
 SELECT school, sex, age, address FROM student_data;
 
 
SELECT * FROM student_data WHERE age> 17;
 
 
SELECT * FROM student_data WHERE school= 'GP' and sex='F' ;

SELECT * FROM student_data
WHERE studytime > 2 and
failures = 0;

SELECT * FROM student_data
WHERE medu > 3 OR fedu > 3;

SELECT * FROM student_data
WHERE traveltime BETWEEN 1 AND 2;




SELECT * FROM student_data
WHERE internet = 'yes' AND
passed = 'yes';

SELECT * FROM student_data
WHERE absences > 10
ORDER BY absences DESC;
 
SELECT * FROM student_data
ORDER BY absences DESC LIMIT 10;


SELECT COUNT(*) FROM student_data;


SELECT AVG(age) FROM student_data;
 
 SELECT MAX(absences),MIN(absences) 
  FROM student_data;
  
  SELECT school ,sex FROM student_data
  GROUP BY school;
  
 
 SELECT Mjob, COUNT(*) FROM student_data
 GROUP BY Mjob;
 
 SELECT sex, AVG(absences) FROM student_data
 GROUP BY sex;
 
 
 SELECT passed , COUNT(*) FROM student_data
 GROUP BY passed;
 
 
 SELECT school,AVG(studytime) FROM student_data
 GROUP BY school
 HAVING AVG(studytime) > 2;
 
 
 SELECT school,COUNT(*),AVG(age) FROM student_data
 GROUP BY school;
 

 
 SELECT 
    e.school,
    e.sex,
    e.age,
    e.passed,
    s.student_id,
    s.student_name
FROM student_data e
INNER JOIN student_details s
ON s.student_id = d.student_id;

DROP TABLE student_details;

 CREATE TABLE student_details(
 student_id INT PRIMARY KEY,
 student_name VARCHAR(20));
 
 INSERT INTO student_details (student_id, student_name)
VALUES
 (1, 'Nazeer'),
 (2, 'Nitish'),
 (3, 'Ravi'),
 (4, 'Satish'),
 (5, 'Karthik'),
 (6, 'Arun'),
 (7, 'Vinay'),
 (8, 'Prinay'),
 (9, 'Siva'),
 (10, 'Mani');
 
 SELECT 
    e.school,
    e.sex,
    e.age,
    e.passed,
    s.student_id,
    s.student_name
FROM student_data e
INNER JOIN student_details s
ON e.student_id = s.student_id;

SELECT * FROM student_data
LEFT JOIN student_details
ON student_data.student_id = student_details.student_id;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 