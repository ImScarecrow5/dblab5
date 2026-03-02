SELECT DISTINCT Subgenre, ID_G AS ID_Genre FROM Type_of_subgenre
SELECT Name AS Name_product FROM Product_information ORDER BY Name DESC

SELECT Subgenre FROM Type_of_subgenre WHERE ID_G = 1
UNION ALL
SELECT Subgenre FROM Type_of_subgenre WHERE ID_G BETWEEN 1 AND 4 ORDER BY Subgenre

SELECT Name FROM Product_information
UNION
SELECT Genre FROM Type_of_genre;


SELECT * FROM Product_information
INNER JOIN Type_of_subgenre ON Product_information.ID_I = Type_of_subgenre.ID_S;

SELECT * FROM Type_of_subgenre
INNER JOIN Type_of_genre ON Type_of_subgenre.ID_G = Type_of_genre.ID_G;

SELECT * FROM Type_of_subgenre
LEFT OUTER JOIN Type_of_genre ON Type_of_subgenre.ID_G = Type_of_genre.ID_G;

SELECT * FROM Shops
LEFT JOIN Product_information ON Shops.ID_M = Product_information.ID_I;

SELECT * FROM Type_of_subgenre
RIGHT OUTER JOIN Type_of_genre ON Type_of_subgenre.ID_G = Type_of_genre.ID_G;

SELECT * FROM Media_type
RIGHT OUTER JOIN Product_information ON Media_type.ID_C = Product_information.ID_I;

SELECT * FROM Type_of_subgenre
FULL OUTER JOIN Type_of_genre ON Type_of_subgenre.ID_G = Type_of_genre.ID_G;

SELECT * FROM Media_type
FULL OUTER JOIN Product_information ON Media_type.ID_C = Product_information.ID_I;







﻿CREATE DATABASE newdbS

CREATE TABLE newtable1(
ID INT NOT NULL PRIMARY KEY IDENTITY(1, 1),
NAME CHAR(20) NOT NULL,
AGE INT
)

ALTER TABLE newtable1
ADD POL CHAR(1)

SELECT * FROM newtable1

DROP TABLE newtable1

CREATE TABLE Product_information(
ID_I BigInt NOT NULL PRIMARY KEY IDENTITY(1,1),
Name CHAR(30) NOT NULL
)

CREATE TABLE Media_type(
ID_C BigInt PRIMARY KEY NOT NULL IDENTITY(1, 1),
Carrier CHAR(15) NOT NULL
)

CREATE TABLE Type_of_subgenre(
ID_S BigInt PRIMARY KEY NOT NULL IDENTITY(1, 1),
Subgenre CHAR(15)
)

CREATE TABLE Type_of_genre(
ID_G BigInt PRIMARY KEY NOT NULL IDENTITY(1, 1),
Genre CHAR(15) NOT NULL
)

CREATE TABLE Supplier(
ID_S BigInt PRIMARY KEY NOT NULL IDENTITY(1, 1),
Company CHAR(20) NOT NULL,
Wholesale_price BigInt NOT NULL
)

CREATE TABLE Shops(
ID_M BigInt PRIMARY KEY NOT NULL IDENTITY(1, 1),
Street CHAR(30) NOT NULL,
Number_of_people_per_day BigInt NOT NULL
)

ALTER TABLE Type_of_subgenre
ADD ID_G BigInt

ALTER TABLE Type_of_subgenre
ADD CONSTRAINT FK_GENRE
FOREIGN KEY (ID_G) REFERENCES Type_of_genre(ID_G)

DROP TABLE Type_of_subgenre

INSERT INTO Product_information (Name) VALUES ('Stronger')
INSERT INTO Product_information (Name) VALUES ('Hollow Knight')
INSERT INTO Product_information (Name) VALUES ('Bohemian Rhapsody')

SELECT * FROM Type_of_genre
SELECT * FROM Type_of_subgenre

INSERT INTO Shops (Street, Number_of_people_per_day) VALUES ('ул. Пушкина', 500)
INSERT INTO Shops (Street, Number_of_people_per_day) VALUES ('ул. Ленина', 350)
INSERT INTO Shops (Street, Number_of_people_per_day) VALUES ('ул. Мира', 400)

SELECT * FROM Shops

UPDATE Shops SET Street='ул. Мира' WHERE ID_M=2

SELECT * FROM Shops

DELETE FROM Shops WHERE ID_M=3

SELECT * FROM Shops

TRUNCATE TABLE Shops

SELECT * FROM Shops

INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Тяжелый рок', 1)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Панк-рок', 1)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Хард-рок', 1)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Рокабилли', 1)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Трэп', 2)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Бум-бэп', 2)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Фонк', 2)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Гангста-рэп', 3)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Хардкор‑рэп', 3)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Джаз‑рэп', 3)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Рэп‑рок', 3)
INSERT INTO Type_of_subgenre (Subgenre, ID_G) VALUES ('Альт хип-хоп', 8);

INSERT INTO Type_of_genre (Genre) VALUES ('Рок')
INSERT INTO Type_of_genre (Genre) VALUES ('Хип-Хоп')
INSERT INTO Type_of_genre (Genre) VALUES ('Экшен')
INSERT INTO Type_of_genre (Genre) VALUES ('Шутер')
INSERT INTO Type_of_genre (Genre) VALUES ('Реп')
INSERT INTO Type_of_genre (Genre) VALUES ('Стелс')

SELECT * FROM Product_information

UPDATE Type_of_subgenre SET Subgenre='Альтернативный', ID_G=3 WHERE ID_S=1

INSERT INTO Media_type (Carrier) VALUES ('CD');
INSERT INTO Media_type (Carrier) VALUES ('Vinyl');
INSERT INTO Media_type (Carrier) VALUES ('Digital');
INSERT INTO Media_type (Carrier) VALUES ('Cassette');
INSERT INTO Media_type (Carrier) VALUES ('Blu-ray');