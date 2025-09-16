USE UniversityDB;

CREATE TABLE IF NOT EXISTS Student_2NFdata (
  Student_ID INT PRIMARY KEY,
  Student_Name VARCHAR(100),
  Contact_No VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS Course_data (
  Course_Name VARCHAR(50) PRIMARY KEY,
  Course_Fee INT
);

CREATE TABLE IF NOT EXISTS Enrollment_data (
  Student_ID INT,
  Course_Name VARCHAR(50),
  PRIMARY KEY (Student_ID, Course_Name),
  FOREIGN KEY (Student_ID) REFERENCES Student_2NFdata(Student_ID),
  FOREIGN KEY (Course_Name) REFERENCES Course_data(Course_Name)
);

INSERT INTO Student_2NFdata (Student_ID, Student_Name, Contact_No)
SELECT DISTINCT Student_ID, Student_Name, Contact_No
FROM Student_1NFdata;


INSERT INTO Course_data (Course_Name, Course_Fee)
SELECT Course_Name, MIN(COALESCE(Course_Fee,0)) AS Course_Fee
FROM Student_1NFdata
WHERE Course_Name IS NOT NULL
GROUP BY Course_Name;

INSERT INTO Enrollment_data (Student_ID, Course_Name)
SELECT Student_ID, Course_Name
FROM Student_1NFdata
WHERE Course_Name IS NOT NULL;

select * from Enrollment_data;
select * from Course_data;
select * from Student_2NFdata;

