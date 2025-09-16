-- Data Retrieval → SELECT, WHERE, ORDER BY, GROUP BY, HAVING.
USE UniversityDB;
 
 -- using  where ,order by
SELECT Student_Name, Course_Name
FROM Student_3NFdata s
JOIN Enrollment_data e ON s.Student_ID = e.Student_ID
WHERE Course_Name = 'SQL'
ORDER BY Student_Name ASC;

-- group by and group by using  having 

SELECT Course_Name, COUNT(Student_ID) AS Total_Students
FROM Enrollment_data
GROUP BY Course_Name
HAVING COUNT(Student_ID) > 3;
 
 -- Aggregate function 
  -- type of aggregate fun  min,max ,sum ,count ,avg
  
  SELECT MAX(Course_Fee) AS Highest_Fee,
       MIN(Course_Fee) AS Lowest_Fee,
       AVG(Course_Fee) AS Average_Fee
FROM Course_data;

UPDATE Course_data
SET Course_Fee = 60000
WHERE Course_Name = 'Spring Boot';

DELETE FROM Contact_data WHERE Student_ID = 102;
DELETE FROM Enrollment_data WHERE Student_ID = 102;
DELETE FROM Student_3NFdata WHERE Student_ID = 102;
