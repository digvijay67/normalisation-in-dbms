CREATE DATABASE IF NOT EXISTS UniversityDB;
USE UniversityDB;

CREATE TABLE Student_data (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100),
    Course_1 VARCHAR(50),
    Course_2 VARCHAR(50),
    Course_3 VARCHAR(50),
    Course_Fee_1 INT,
    Course_Fee_2 INT,
    Course_Fee_3 INT,
    Contact_No VARCHAR(15)
);

INSERT INTO Student_data (Student_ID, Student_Name, Course_1, Course_2, Course_3, Course_Fee_1, Course_Fee_2, Course_Fee_3, Contact_No)
VALUES
(101, 'Digvijaysing', 'React js', 'Data Science', 'QA Analysis', 5000, 4000, 6000, '9876543210'),
(102, 'Patil Piyush', 'Azure', 'FULL stack development', NULL, NULL, 5000, 4500, '9876541230'),
(103, 'Akash Dubey', 'AWS', 'Red hat', 'Data Structure and Algorithm', 40000, 65000, 45000, '9876512345'),
(104, 'Ajay Sngh', 'Python', 'AI', 'Machine Learning', 35000, 40000, NULL, '9876549870'),
(105, 'Rohan Fuke', 'Java', 'Spring Boot', 'Microservices', 30000, 25000, 27000, '9876501234'),
(106, 'Anjali Deshmukh', 'C++', 'Data Structure', NULL, 20000, 22000, NULL, '9876598765'),
(107, 'Aditya Kulkarni', 'JavaScript', 'Node.js', 'React js', 28000, 30000, 32000, '9876541122'),
(108, 'Saurabh Shelke', 'Azure', 'DevOps', NULL, 15000, 18000, NULL, '9876511987'),
(109, 'Vikram patel', 'AWS', 'Docker', 'Kubernetes', 40000, 45000, 42000, '9876523344'),
(110, 'Pooja pande', 'Python', 'Data Analysis', 'SQL', 35000, 37000, 36000, '9876545566'),
(111, 'Karan Pawar', 'React js', 'Angular', NULL, 30000, 31000, NULL, '9876547788'),
(112, 'Divya Raut', 'Machine Learning', 'AI', 'Python', 40000, 42000, 41000, '9876599900'),
(113, 'Rahul Jain', 'Full Stack', 'React js', 'Node.js', 38000, 39000, 37000, '9876512233'),
(114, 'Simran Kaur', 'C#', '.NET', NULL, 25000, 27000, NULL, '9876543344'),
(115, 'Mohit Yadav', 'Java', 'Spring', 'Hibernate', 30000, 32000, 31000, '9876521122'),
(116, 'Neha khandalkar', 'Data Science', 'Python', 'AI', 40000, 42000, 43000, '9876544455'),
(117, 'Siddharth Patil', 'AWS', 'DevOps', 'Docker', 45000, 47000, 46000, '9876546677'),
(118, 'Isha pardeshi', 'Python', 'Data Analysis', NULL, 35000, 36000, NULL, '9876548899'),
(119, 'Ritesh Gupta', 'React js', 'JavaScript', 'Node.js', 38000, 39000, 40000, '9876512341'),
(120, 'Mansi Wagh', 'Full Stack', 'Angular', 'SQL', 36000, 37000, 38000, '9876523456');

select * from Student_data;