SELECT * FROM Product_information
SELECT * FROM Media_type
SELECT * FROM Shops
SELECT * FROM Supplier
SELECT * FROM Type_of_genre
SELECT * FROM Type_of_subgenre


SELECT DISTINCT Subgenre, ID_G FROM Type_of_subgenre
SELECT DISTINCT ID_G FROM Type_of_subgenre


SELECT Subgenre, ID_G FROM Type_of_subgenre ORDER BY ID_G
SELECT Name FROM Product_information ORDER BY Name

SELECT Subgenre, ID_G FROM Type_of_subgenre WHERE ID_G > 1

SELECT Subgenre, ID_G FROM Type_of_subgenre WHERE Subgenre LIKE '%ðýï'
SELECT Name FROM Product_information WHERE Name LIKE '%Hol%'


SELECT Subgenre, ID_G FROM Type_of_subgenre WHERE ID_G IS NOT NULL
SELECT Name FROM Product_information WHERE Name IS NULL


SELECT Subgenre, ID_G FROM Type_of_subgenre WHERE ID_G BETWEEN 1 AND 2
SELECT Subgenre, ID_G FROM Type_of_subgenre WHERE ID_G NOT BETWEEN 1 AND 2

SELECT Subgenre, ID_G FROM Type_of_subgenre WHERE Subgenre LIKE '%ðýï%%' ESCAPE '!'