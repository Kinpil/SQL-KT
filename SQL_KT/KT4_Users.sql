-- КТ 4: Создание 5 пользователей и назначение прав

USE master;
GO

-- 1. Создаю логины (аккаунты для входа на сервер)
CREATE LOGIN UserManager WITH PASSWORD = 'Manager123!';
CREATE LOGIN UserSeller WITH PASSWORD = 'Seller123!';
CREATE LOGIN UserHR WITH PASSWORD = 'HR123!';
CREATE LOGIN UserAuditor WITH PASSWORD = 'Auditor123!';
CREATE LOGIN UserService WITH PASSWORD = 'Service123!';
GO

USE AutoSalon;
GO

-- 2. Создаю пользователей (привязываю их к базе данных)
CREATE USER UserManager FOR LOGIN UserManager;
CREATE USER UserSeller FOR LOGIN UserSeller;
CREATE USER UserHR FOR LOGIN UserHR;
CREATE USER UserAuditor FOR LOGIN UserAuditor;
CREATE USER UserService FOR LOGIN UserService;
GO

-- 3. Назначаю права (GRANT) и ограничения
-- Пользователь 1: Менеджер (только смотрит клиентов)
GRANT SELECT ON Customers TO UserManager;

-- Пользователь 2: Продавец (смотрит клиентов и добавляет продажи)
GRANT SELECT ON Customers TO UserSeller;
GRANT SELECT, INSERT ON Sales TO UserSeller;

-- Пользователь 3: HR (работает только с сотрудниками)
GRANT SELECT, INSERT, UPDATE ON Employees TO UserHR;

-- Пользователь 4: Аудитор (может смотреть всё, но менять ничего не может)
ALTER ROLE db_datareader ADD MEMBER UserAuditor;

-- Пользователь 5: Мастер сервиса (смотрит машины и оформляет заказы)
GRANT SELECT ON Cars TO UserService;
GRANT SELECT, INSERT ON ServiceOrders TO UserService;
GO

PRINT 'Пользователи успешно созданы, права назначены!';