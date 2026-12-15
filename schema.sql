CREATE DATABASE IF NOT EXISTS kari;

USE kari;

CREATE TABLE clients(
    -> id INT PRIMARY KEY AUTO_INCREMENT,
    -> nom VARCHAR(100) NOT NULL,
    -> prenom VARCHAR(100) NOT NULL,
    -> telephone CHAR(10) NOT NULL UNIQUE,
    -> email VARCHAR(150),
    -> ville VARCHAR(100),
    -> date_permis DATE,
    ->
    -> CHECK(telephone REGEXP '^06[0-9]{8}$')
    -> );

    