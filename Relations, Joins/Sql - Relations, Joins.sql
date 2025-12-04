CREATE DATABASE Company;

USE Company;

CREATE TABLE Countries (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

CREATE TABLE Cities (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    CountryId INT NOT NULL FOREIGN KEY REFERENCES Countries(Id)
);

CREATE TABLE Employees (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Surname NVARCHAR(50) NOT NULL,
    Age INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    Position NVARCHAR(100) NOT NULL,
    IsDeleted BIT NOT NULL,
    CityId INT NOT NULL FOREIGN KEY REFERENCES Cities(Id)
);

INSERT INTO Countries (Name)
VALUES
('Azerbaijan'),
('Turkey'),
('USA');

INSERT INTO Cities (Name, CountryId)
VALUES
('Baku', 1),
('Ganja', 1),
('Istanbul', 2),
('Ankara', 2),
('New York', 3);

INSERT INTO Employees (Name, Surname, Age, Salary, Position, IsDeleted, CityId)
VALUES
('Aksin', 'Ismayilov', 25, 1800.00, 'Reception', 0, 1),
('Elvin', 'Quliyev', 30, 2500.00, 'Developer', 0, 3),
('Leyla', 'Mammadova', 28, 3200.00, 'Manager', 0, 5),
('Ramil', 'Huseynov', 45, 1500.00, 'Reception', 1, 2),
('Sevda', 'Aliyeva', 29, 2100.00, 'Designer', 1, 4);


SELECT e.Id, e.Name, e.Surname, e.Age, e.Salary, e.Position, c.Name AS City, co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id;

SELECT e.Name, co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.Salary > 2000;

SELECT c.Name AS City, co.Name AS Country
FROM Cities c
JOIN Countries co ON c.CountryId = co.Id;

SELECT e.Name, e.Surname, e.Age, e.Salary, e.Position, e.IsDeleted, c.Name AS City, co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.Position = 'Reseption';

SELECT e.Name, e.Surname, c.Name AS City, co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.IsDeleted = 1;
