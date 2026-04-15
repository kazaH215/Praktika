-- ==========================================
-- СОЗДАНИЕ БАЗЫ ДАННЫХ «Хранитель ПРО»
-- ==========================================

-- Удаляем старые таблицы (если есть)
DROP TABLE IF EXISTS Access;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Resources;
DROP TABLE IF EXISTS Roles;

-- Создаём таблицы
CREATE TABLE Roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL
);

CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    role_id INT REFERENCES Roles(role_id)
);

CREATE TABLE Resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE Access (
    access_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(user_id),
    resource_id INT REFERENCES Resources(resource_id),
    access_type VARCHAR(50)
);

-- Заполняем данными
INSERT INTO Roles (role_name) VALUES ('Admin'), ('User');

INSERT INTO Users (username, password, email, role_id) VALUES
('ivan', '1234', 'ivan@mail.com', 1),
('petr', '1234', 'petr@mail.com', 2),
('anna', '1234', 'anna@mail.com', 2);

INSERT INTO Resources (resource_name, description) VALUES
('Документ 1', 'Описание 1'),
('Документ 2', 'Описание 2'),
('Документ 3', 'Описание 3');

INSERT INTO Access (user_id, resource_id, access_type) VALUES
(1, 1, 'read'),
(2, 2, 'write'),
(3, 3, 'read');

-- Проверка (посмотреть, что получилось)
SELECT * FROM Roles;
SELECT * FROM Users;
SELECT * FROM Resources;
SELECT * FROM Access;