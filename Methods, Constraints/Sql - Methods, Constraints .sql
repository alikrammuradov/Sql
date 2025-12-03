create database Course
use Course
create table Teachers( 
    Id INT PRIMARY KEY IDENTITY(1,1),
   [Name] NVARCHAR(50),
    Surname NVARCHAR(50),
    Email NVARCHAR(100),
    Age INT,
    Salary DECIMAL(10,2)
);
INSERT INTO Teachers ([Name], Surname, Email, Age, Salary)
VALUES
('Aysel', 'Karimova', 'aysel@mail.ru', 30, 2700),
('Cavidan', 'Mammadzade', 'cavidan@gmail.com', 33, 2000),
('Nigar', 'Aliyeva', 'nigar@mail.ru', 28, 1700);


SELECT * 
FROM Teachers
WHERE Age > (SELECT AVG(Age) FROM Teachers);

SELECT *
FROM Teachers
WHERE Salary BETWEEN 1000 AND 3000;

SELECT Name, Surname
FROM Teachers
WHERE Email LIKE '%@mail.ru';
 
 SELECT *
FROM Teachers
WHERE Name LIKE 'C%';

