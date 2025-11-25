-- Active: 1764065393659@@127.0.0.1@5432@exam
CREATE DATABASE Exam



CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(50)
);


CREATE TABLE cars (
    id SERIAL PRIMARY KEY,
    model VARCHAR(50),
    year INT,
    color VARCHAR(20),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);


INSERT INTO users (firstname, lastname, email, password) VALUES
('Umidbek', 'tuxtayev', 'umidbek@example.com', 'qwerty123'),
('Durdona', 'Tursunova', 'durdona@example.com', 'qwerty456'),
('Kamronbek', 'Asrorov', 'kamronbek@example.com', 'qwerty789');


INSERT INTO categories (category_name) VALUES
('Sedan'),
('Hatchback'),
('SUV');


INSERT INTO cars (model, year, color, category_id) VALUES
('Malibu', 2021, 'Qizil', 1),
('Nexia', 2020, 'Moviy', 2),
('Damas', 2019, 'Yashil', 3);