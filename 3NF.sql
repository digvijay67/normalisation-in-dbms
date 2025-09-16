USE UniversityDB;

CREATE TABLE Student_3NFdata (
  Student_ID INT PRIMARY KEY,
  Student_Name VARCHAR(100)
);
CREATE TABLE Contact_data (
  Contact_ID INT AUTO_INCREMENT PRIMARY KEY,
  Student_ID INT,
  Contact_No VARCHAR(15),
  FOREIGN KEY (Student_ID) REFERENCES Student_3NFdata(Student_ID)
);

insert into Student_3NFdata (Student_ID,Student_Name)
select distinct Student_ID,Student_Name
From Student_1NFdata;

insert into Contact_data (Student_ID,Contact_No)
select distinct Student_ID,Contact_No
From Student_1NFdata where Contact_No is not null;

INSERT IGNORE INTO Course_data (Course_Name, Course_Fee)
SELECT Course_Name, MIN(COALESCE(Course_Fee,0))
FROM Student_1NFdata
WHERE Course_Name IS NOT NULL
GROUP BY Course_Name;

INSERT INTO Enrollment_data (Student_ID, Course_Name)
SELECT DISTINCT Student_ID, Course_Name
FROM Student_1NFdata
WHERE Course_Name IS NOT NULL
ON DUPLICATE KEY UPDATE Course_Name = VALUES(Course_Name);

select * from Student_3NFdata;
select * from Contact_data;
select * from Enrollment_data;
select * from Course_data;

