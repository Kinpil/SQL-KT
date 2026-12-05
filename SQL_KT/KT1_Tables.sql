-- КТ1: Установка СУБД, создание БД и таблиц

-- Создание базы данных (если её еще нет)
CREATE DATABASE AutoSalon;
GO

USE AutoSalon;
GO

-- Блок 1: Создание 10 таблиц (в сумме 49 полей)

CREATE TABLE Brands (
    BrandID INT PRIMARY KEY IDENTITY(1,1),
    BrandName NVARCHAR(50) NOT NULL,
    Country NVARCHAR(50)
);

CREATE TABLE Models (
    ModelID INT PRIMARY KEY IDENTITY(1,1),
    BrandID INT FOREIGN KEY REFERENCES Brands(BrandID),
    ModelName NVARCHAR(50) NOT NULL,
    ReleaseYear INT
);

CREATE TABLE Cars (
    CarID INT PRIMARY KEY IDENTITY(1,1),
    ModelID INT FOREIGN KEY REFERENCES Models(ModelID),
    Color NVARCHAR(30),
    Price DECIMAL(10,2),
    VIN VARCHAR(17),
    Status NVARCHAR(20) DEFAULT 'В наличии'
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Phone VARCHAR(20),
    Email NVARCHAR(100),
    BirthDate DATE
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Position NVARCHAR(50),
    Phone VARCHAR(20),
    HireDate DATE
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT FOREIGN KEY REFERENCES Cars(CarID),
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    EmployeeID INT FOREIGN KEY REFERENCES Employees(EmployeeID),
    SaleDate DATE,
    FinalPrice DECIMAL(10,2)
);

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY IDENTITY(1,1),
    SupplierName NVARCHAR(100),
    ContactPerson NVARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE Parts (
    PartID INT PRIMARY KEY IDENTITY(1,1),
    PartName NVARCHAR(100),
    SupplierID INT FOREIGN KEY REFERENCES Suppliers(SupplierID),
    Price DECIMAL(10,2),
    StockQuantity INT
);

CREATE TABLE Services (
    ServiceID INT PRIMARY KEY IDENTITY(1,1),
    ServiceName NVARCHAR(100),
    Price DECIMAL(10,2)
);

CREATE TABLE ServiceOrders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT FOREIGN KEY REFERENCES Cars(CarID),
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    ServiceID INT FOREIGN KEY REFERENCES Services(ServiceID),
    OrderDate DATE,
    TotalCost DECIMAL(10,2)
);
GO

-- Блок 2: Заполнение тестовыми данными

INSERT INTO Brands (BrandName, Country) VALUES 
('Toyota', 'Япония'), ('BMW', 'Германия'), ('Lada', 'Россия'), ('Kia', 'Корея');

INSERT INTO Models (BrandID, ModelName, ReleaseYear) VALUES 
(1, 'Camry', 2023), (2, 'X5', 2022), (3, 'Vesta', 2023), (4, 'Rio', 2021);

INSERT INTO Cars (ModelID, Color, Price, VIN, Status) VALUES 
(1, 'Белый', 2500000, 'VIN1111111111111', 'Продана'),
(2, 'Черный', 8000000, 'VIN2222222222222', 'В наличии'),
(3, 'Серебристый', 1500000, 'VIN3333333333333', 'Продана'),
(4, 'Красный', 1800000, 'VIN4444444444444', 'В наличии');

INSERT INTO Customers (FirstName, LastName, Phone, Email, BirthDate) VALUES 
('Иван', 'Иванов', '+79990001122', 'ivan@mail.ru', '1990-05-15'),
('Анна', 'Смирнова', '+79995556677', 'anna@mail.ru', '1985-10-20'),
('Петр', 'Сидоров', '+79998889900', 'petr@mail.ru', '2000-01-30');

INSERT INTO Employees (FirstName, LastName, Position, Phone, HireDate) VALUES 
('Алексей', 'Петров', 'Менеджер', '+79110000001', '2020-01-15'),
('Мария', 'Козлова', 'Старший менеджер', '+79110000002', '2018-05-10');

INSERT INTO Sales (CarID, CustomerID, EmployeeID, SaleDate, FinalPrice) VALUES 
(1, 1, 1, '2024-01-10', 2450000),
(3, 2, 2, '2024-02-15', 1450000);

INSERT INTO Suppliers (SupplierName, ContactPerson, Phone) VALUES 
('ООО АвтоДеталь', 'Николай', '+74950001122'),
('ИП Запчасти Плюс', 'Сергей', '+74950003344');

INSERT INTO Parts (PartName, SupplierID, Price, StockQuantity) VALUES 
('Масляный фильтр', 1, 500, 100), ('Тормозные колодки', 2, 3000, 50);

INSERT INTO Services (ServiceName, Price) VALUES 
('Замена масла', 1500), ('Шиномонтаж', 2000), ('Диагностика', 1000);

INSERT INTO ServiceOrders (CarID, CustomerID, ServiceID, OrderDate, TotalCost) VALUES 
(2, 3, 1, '2024-03-01', 1500),
(4, 1, 2, '2024-03-05', 2000);
GO

-- Блок 3: 7 аналитических запросов
-- (Использованы JOIN, AS, WHERE, GROUP BY, HAVING, ORDER BY. Без *)

-- 1. AS и WHERE
SELECT 
    c.LastName AS Фамилия, 
    c.FirstName AS Имя, 
    c.Phone AS Телефон
FROM Customers AS c
WHERE c.BirthDate > '1988-01-01';

-- 2. JOIN
SELECT 
    m.ModelName AS Модель, 
    s.FinalPrice AS Цена_продажи
FROM Sales AS s
JOIN Cars AS c ON s.CarID = c.CarID
JOIN Models AS m ON c.ModelID = m.ModelID;

-- 3. GROUP BY и ORDER BY
SELECT 
    e.LastName AS Фамилия_сотрудника,
    SUM(s.FinalPrice) AS Общая_выручка
FROM Sales AS s
JOIN Employees AS e ON s.EmployeeID = e.EmployeeID
GROUP BY e.LastName
ORDER BY Общая_выручка DESC;

-- 4. HAVING
SELECT 
    c.LastName AS Фамилия_клиента,
    SUM(so.TotalCost) AS Сумма_по_сервису
FROM ServiceOrders AS so
JOIN Customers AS c ON so.CustomerID = c.CustomerID
GROUP BY c.LastName
HAVING SUM(so.TotalCost) > 1000;

-- 5. JOIN и WHERE
SELECT 
    b.BrandName AS Марка,
    m.ModelName AS Модель,
    c.Status AS Статус
FROM Cars AS c
JOIN Models AS m ON c.ModelID = m.ModelID
JOIN Brands AS b ON m.BrandID = b.BrandID
WHERE b.BrandName = 'BMW' AND c.Status = 'В наличии';

-- 6. Группировка с JOIN
SELECT 
    b.BrandName AS Марка,
    COUNT(c.CarID) AS Количество_машин
FROM Brands AS b
JOIN Models AS m ON b.BrandID = m.BrandID
JOIN Cars AS c ON m.ModelID = c.ModelID
GROUP BY b.BrandName
ORDER BY Количество_машин DESC;

-- 7. Сложный запрос с JOIN, GROUP BY и HAVING
SELECT 
    sup.SupplierName AS Поставщик,
    SUM(p.Price * p.StockQuantity) AS Общая_стоимость_товара
FROM Suppliers AS sup
JOIN Parts AS p ON sup.SupplierID = p.SupplierID
GROUP BY sup.SupplierName
HAVING SUM(p.Price * p.StockQuantity) > 5000;
GO

-- Бонус для защиты: Проверка количества таблиц и полей
SELECT 
    t.name AS Имя_таблицы, 
    COUNT(c.name) AS Количество_полей
FROM sys.tables AS t
JOIN sys.columns AS c ON t.object_id = c.object_id
GROUP BY t.name
ORDER BY t.name;
GO