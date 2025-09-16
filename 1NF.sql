USE UniversityDB;

CREATE TABLE Student_1NFdata (
    Student_ID INT,
    Student_Name VARCHAR(100),
    Course_Name VARCHAR(50) ,
    Course_Fee INT,
    Contact_No VARCHAR(15),
    PRIMARY KEY (Student_ID, Course_Name)
);

INSERT INTO Student_1NFdata (Student_ID, Student_Name, Course_Name, Course_Fee, Contact_No)
SELECT Student_ID, Student_Name, Course_1, Course_Fee_1, Contact_No FROM Student_data WHERE Course_1 IS NOT NULL
UNION ALL
SELECT Student_ID, Student_Name, Course_2, Course_Fee_2, Contact_No FROM Student_data WHERE Course_2 IS NOT NULL
UNION ALL
SELECT Student_ID, Student_Name, Course_3, Course_Fee_3, Contact_No FROM Student_data WHERE Course_3 IS NOT NULL;

select * FROM Student_1NFdata;
