CREATE DATABASE newdbS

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
Subgenre CHAR(15) NOT NULL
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

SELECT * FROM Product_information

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

INSERT INTO Type_of_genre (Genre) VALUES ('Рок')
INSERT INTO Type_of_genre (Genre) VALUES ('Хип-Хоп')
INSERT INTO Type_of_genre (Genre) VALUES ('Экшен')
INSERT INTO Type_of_genre (Genre) VALUES ('Шутер')
INSERT INTO Type_of_genre (Genre) VALUES ('Реп')
INSERT INTO Type_of_genre (Genre) VALUES ('Стелс')

SELECT * FROM Type_of_subgenre

UPDATE Type_of_subgenre SET Subgenre='Альтернативный', ID_G=3 WHERE ID_S=1