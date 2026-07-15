CREATE TABLE Student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    date_of_birth DATE
);

INSERT INTO Student (id,name,age,date_of_birth)
VALUES (1,'Arun',20,'2005-06-10');
VALUES (2, 'Priya', 22, '2003-02-15');


SELECT * FROM student;