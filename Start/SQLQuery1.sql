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