CREATE DATABASE user_repository;

CREATE SCHEMA user_storage;

CREATE TABLE user_storage.persons
(
    name VARCHAR(128) NOT NULL,
    surname VARCHAR(128) NOT NULL,
    age SMALLINT NOT NULL CHECK (age >= 0 AND age <= 140),
    phone_number VARCHAR(32) CHECK (phone_number ~ '^(\+7|8)\s?\(?\d{3}\)?[\s-]?\d{3}[\s-]?\d{2}[\s-]?\d{2}$'),
    city_of_living VARCHAR(128),
    PRIMARY KEY(name, surname, age)
);