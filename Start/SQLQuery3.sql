create database APA101
use APA101

create table Students(
 ID int,
 [Name] nvarchar(20),
 Surname nvarchar(50),
 Age int

)
DROP TABLE Students

ALTER TABLE Students
ADD [Address] nvarchar(100)

ALTER TABLE Students
DROP COLUMN [Address]

EXEC sp_rename Stu,Students

EXEC sp_rename 'Students.Surname',Lastname

insert into Students
values(2,'Zulfuqar','Abasov',19)
SELECT * FROM Users
WHERE Age < 20


select Lastname Surname from Students 

SELECT * FROM Students WHERE Lastname LIKE '%aba%'

UPDATE Students SET Age=29 where id=1

DELETE FROM Students WHERE Id=2

create database Company
use Company
create table Users(
Id int,
[Name] nvarchar(50),
Surname nvarchar(50),
Age int,
Email nvarchar(50)
)
insert into Users
values(1,'Lale','Abasova',19,'gulare43@gmail.com')


create database Company
use Company
CREATE TABLE Users(
    Id INT,
    Name NVARCHAR(50),
    Surname NVARCHAR(50),
    Age INT,
    Email NVARCHAR(50)
)
INSERT INTO Users
VALUES (4,'Zeyneb','Haciyeva',13,'zeyno34@gmail.com')