USE world;

-- Create the Disease Table

START TRANSACTION;

CREATE TABLE Disease (
    ID VARCHAR(3) PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Type VARCHAR(50) NOT NULL,
    Scale INT NOT NULL,
    Cure ENUM('Yes', 'No') NOT NULL,
    Vaccine ENUM('Yes', 'No') NOT NULL,
    CountryCode CHAR(3) NOT NULL,
    CityID INT(11) NOT NULL,
    CONSTRAINT fk_disease_country FOREIGN KEY (CountryCode) REFERENCES Country(Code),
    CONSTRAINT fk_disease_city FOREIGN KEY (CityID) REFERENCES City(ID)
);

INSERT INTO Disease (ID, Name, Type, Scale, Cure, Vaccine, CountryCode, CityID) VALUES
('A1', 'Influenza', 'Viral', 6, 'Yes', 'Yes', 'USA', 3793),
('B1', 'Malaria', 'Parasitic', 8, 'Yes', 'No', 'NGA', 2776),
('C1', 'Diabetes Mellitus', 'Metabolic', 7, 'No', 'No', 'IND', 1025),
('D1', 'Tuberculosis', 'Bacterial', 9, 'Yes', 'Yes', 'ZAF', 733),
('E1', 'Ebola Virus', 'Viral', 10, 'No', 'Yes', 'COD', 2303),
('F1', 'Hepatitis B', 'Viral', 7, 'No', 'Yes', 'CHN', 1890),
('G1', 'Dengue Fever', 'Viral', 6, 'No', 'Yes', 'BRA', 206),
('H1', 'Cholera', 'Bacterial', 8, 'Yes', 'Yes', 'BGD', 150),
('I1', 'Alzheimer\'s Disease', 'Neurodegenerative', 9, 'No', 'No', 'GBR', 456),
('J1', 'HIV/AIDS', 'Viral', 10, 'No', 'No', 'ZWE', 4068),
('K1', 'Rabies', 'Viral', 10, 'No', 'Yes', 'IND', 1024);

COMMIT;

-- Create the asianmainexport Table

START TRANSACTION;

CREATE TABLE asianmainexport (
    countryCode VARCHAR(3),
    product VARCHAR(50),
    prodValue decimal(14,2),
    prodYear INT
);

INSERT INTO asianmainexport (countryCode, product, prodValue, prodYear) 
VALUES ('AFG', 'Coal', 1030000000, 2022),
('IND', 'Petroleum', 86200000000, 2022),
('CHN', 'Transmitters', 272000000000, 2022),
('IDN', 'Coal', 50800000000, 2022),
('PAK', 'Rice', 2550000000, 2022),
('BGD', 'Shirts', 9060000000, 2022),
('JPN', 'Cars', 89000000000, 2022),
('PHL', 'Integrated Circuits', 32400000000, 2022),
('VNM', 'Transmitters', 58500000000, 2022),
('IRN', 'Petroleum', 585000000, 2022),
('TUR', 'Petroleum', 12300000000, 2022),
('THA', 'Office Machine Parts', 19300000000, 2022),
('MMR', 'Petroleum', 3490000000, 2022),
('KOR', 'Integrated Circuits', 121000000000, 2022),
('IRQ', 'Petroleum', 111000000000, 2023),
('SAU', 'Petroleum', 236000000000, 2022),
('UZB', 'Gold', 5180000000, 2022),
('YEM', 'Petroleum', 992000000, 2022),
('MYS', 'Integrated Circuits', 78900000000, 2022),
('NPL', 'Olive Oil', 184000000, 2022),
('PRK', 'Tungsten Ore', 30900000, 2022),
('SYR', 'Olive Oil', 140000000, 2022),
('LKA', 'Tea', 1290000000, 2022),
('KAZ', 'Petroleum', 47600000000, 2022),
('KHM', 'Knit Sweaters', 3090000000, 2022),
('JOR', 'Potassic Fertilizers', 2130000000, 2022),
('AZE', 'Petroleum', 19400000000, 2022),
('TJK', 'Gold', 64000000, 2022),
('ARE', 'Rolled Tobacco', 4400000000, 2022),
('ISR', 'Diamonds', 10500000000, 2022),
('LAO', 'Electricity', 2380000000, 2022),
('KGZ', 'Gold', 145000000, 2022),
('TKM', 'Petroleum', 9210000000, 2022),
('SGP', 'Glass Working Machines', 1210000000, 2022),
('PSE', 'Glazed Ceramics', 23100000, 2022),
('LBN', 'Diamonds', 439000000, 2022),
('OMN', 'Petroleum', 32800000000, 2022),
('KWT', 'Petroleum', 62600000000, 2022),
('MNG', 'Coal', 6480000000, 2022),
('ARM', 'Copper', 722000000, 2022),
('QAT', 'Petroleum', 66900000000, 2022),
('BHR', 'Iron Ore', 1610000000, 2022),
('TLS', 'Petroleum', 2590000, 2022),
('CYP', 'Passenger and Cargo Ships', 1340000000, 2022),
('BTN', 'Iron Alloys', 251000000, 2022),
('MDV', 'Planes, Helicopters, and Spacecraft', 433000000, 2022),
('BRN', 'Petroleum', 4940000000, 2022),
('GEO', 'Copper', 1030000000, 2022);

COMMIT;

-- Create the Games Table

START TRANSACTION;

CREATE TABLE Games (
    GameID CHAR(3) PRIMARY KEY,
    Title VARCHAR(50) NOT NULL,
    Genre VARCHAR(20) NOT NULL,
    ReleaseYear YEAR NOT NULL,
    Developer VARCHAR(50) NOT NULL,
    Code CHAR(3) NOT NULL,
    Price DECIMAL(6, 2)
);

INSERT INTO Games (GameID, Title, Genre, ReleaseYear, Developer, Code, Price) VALUES
('A23', 'Elden Ring', 'RPG', 2022, 'FromSoftware Inc.', 'USA', '59.99'),
('B52', 'Modern Warfare 2', 'FPS', 2009, 'InfinityWard', 'USA', '19.99'),
('C56', 'Sekiro', 'RPG', 2019, 'FromSoftware Inc.', 'JPN', '59.99'),
('D78', 'Valorant', 'FPS', 2020, 'RiotGames', 'USA', '0.00'),
('E65', 'League of Legends', 'MOBA', 2009, 'RiotGames', 'USA', '0.00'),
('F02', 'Batman: Arkham Knight', 'RPG', 2015, 'Rocksteady Studios', 'GBR', '19.99'),
('G45', 'Monster Hunter: World', 'RPG', 2018, 'Capcom', 'JPN', '29.99'),
('H63', 'Marvel\'s Spider-man', 'RPG', 2018, 'Insomniac Games', 'USA', '59.99'),
('I52', 'Counter Strike 2', 'FPS', 2023, 'Valve', 'USA', '0.00'),
('J58', 'Overwatch 2', 'FPS', 2022, 'Blizzard Entertainment', 'USA', '0.00'),
('K67', 'Tekken 8', 'Fighting', 2024, 'Bandai Namco Studios', 'JPN', '69.99');

COMMIT;

-- JOIN QUERIES

-- Join country with city & population & show cities with population more than 1 mils.

SELECT c.Name AS Country, ct.Name AS City, ct.Population
FROM Country c
JOIN City ct ON c.Code = ct.CountryCode
WHERE ct.Population > 1000000
GROUP BY c.Name, ct.Name, ct.Population;

-- Join Country with CountryLanguage and Percentage. Display the official languages spoken in each country along with their respective percentages of usage.

SELECT c.Name AS Country, cl.Language, cl.Percentage
FROM Country c 
JOIN CountryLanguage cl ON c.Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY c.Name, cl.Language, cl.Percentage;

-- Join Country with Disease, Type, and Scale. Focuse on diseases with a scale greater than 7. It retrieves the names of countries along with the names, types, and scales of these diseases.

SELECT c.Name AS Country, d.Name AS Disease, d.Type, d.Scale
FROM Country c
CROSS JOIN Disease d
WHERE d.Scale > 7
GROUP BY c.Name, d.Name, d.Type, d.Scale;

-- City with Country and District. Display the names of cities along with their respective countries and districts. It specifically filters the results to include only cities within the United States.

SELECT ct.Name AS City, c.Name AS Country, ct.District
FROM City ct
JOIN Country c ON ct.CountryCode = c.Code
WHERE c.Code = 'USA'
GROUP BY ct.Name, c.Name, ct.District;

-- Join Country with Language and Percentage. Retrieve the official languages and their percentages for a selected set of countries (Australia, France, Japan, South Korea, USA, Vietnam).

SELECT c.Name AS Country, cl.Language, cl.Percentage
FROM Country c
JOIN CountryLanguage cl ON c.Code = cl.CountryCode
WHERE c.Code IN ('AUS', 'FRA', 'JPN', 'KOR', 'USA', 'VNM')
GROUP BY c.Name, cl.Language, cl.Percentage;

-- SUB-QUERIES

-- Subquery for the average life expectancy of countries that have less than the average GNP. To show that countries that have less money are more likely to die earlier on average. 
SELECT AVG(LifeExpectancy) AS 'Avg. Life Expectancy'
FROM Country
WHERE GNP < (
	SELECT AVG(GNP) 
    FROM Country
);

-- Subquery to show the number of asian countries that export the same product. It's to show what product is the most exported from Asia. 
SELECT product, count(distinct countryCode) as num_Countries
FROM (
	SELECT countryCode, product
    FROM asianmainexport
) AS product_countries
GROUP BY product;

-- Subquery to show the overall total value of Petroleum vs the rest of the products in Asia. Results show non-pretroleum is 
-- greather than petroleum. Percentage wise petroleum value shares 47% of the total value while non-petroleum is around 52% of the total value.

 WITH petroleum_total AS ( 
	SELECT SUM(prodValue) AS petroleum_value
	FROM asianmainexport
	WHERE product = 'Petroleum'
 ),
 non_petroleum_total AS (
	SELECT SUM(prodValue) AS non_petroleum_value
	FROM asianmainexport
    WHERE product != 'Petroleum'
 )
 SELECT 'Petroleum' AS product_category, petroleum_value, non_petroleum_value,
	petroleum_value + non_petroleum_value AS total_value
FROM petroleum_total, non_petroleum_total;

-- Subquery where you get the total amount of sales for the game Sekiro if each person in Japan bought a copy of the game and the total amount 
-- of sales for the game Elden Ring if each person in USA bought a copy of the game. As result Elden Ring sales in USA got the most sales compared to Sekiro in Japan.

SELECT
    (SELECT SUM(c.Population) * 59.99
     FROM Country c
     WHERE Name = 'Japan') AS Sekiro_Japan_Sales,
    (SELECT SUM(c.Population) * 59.99
     FROM Country c
     WHERE LocalName = 'United States') AS EldenRing_USA_Sales;
     
-- Subquery that calculates the percentage of the world's population that speaks each language. 
SELECT Language, 
  ROUND(100.0 * SUM(c.Population * l.Percentage / 100.0) / 
    (SELECT SUM(Population) FROM Country), 2) AS PercentWorldPopulation
FROM CountryLanguage l
JOIN Country c ON l.CountryCode = c.Code
GROUP BY Language
ORDER BY PercentWorldPopulation DESC;

-- CHOICE QUERIES 1

-- Query for the details of diseases that have a vaccine but no cure
SELECT Name, Type, Cure, Vaccine, CountryCode
FROM Disease
WHERE Vaccine = 'Yes' AND Cure = 'No';

-- Query for the main export products and their values for all countries that are greater than 1 billion
SELECT countryCode, product, prodValue
FROM asianmainexport
WHERE prodValue > 1000000000;

-- Query to find all RPG games released after 2010:
SELECT Title, ReleaseYear, Developer, Price
FROM Games
WHERE Genre = 'RPG' AND ReleaseYear > 2010;

-- Query that gets the average price of games by genre:
SELECT Genre, AVG(Price) AS AveragePrice
FROM Games
GROUP BY Genre;

-- Query that lists developers who have developed games priced over $50, sorted by the release year of the game:
SELECT Developer, Title
FROM Games
WHERE Price > 50
ORDER BY ReleaseYear;

-- CHOICE QUERIES 2

-- Select all diseases where the scale is >= 6 and are not viral
SELECT Name, type, scale
FROM Disease
WHERE Scale >= 6
AND Type != 'Viral';

-- query with scale of disease per city 
SELECT c.Name AS city_name,
       d.Name AS disease_name,
       d.Scale AS disease_scale
FROM City c
CROSS JOIN Disease d
ORDER BY city_name, disease_name;

-- segment all  countries that have common main export and put it in alphabetical order
SELECT product, GROUP_CONCAT(countryCode ORDER BY countryCode) AS Countries
FROM asianmainexport
GROUP BY product
ORDER BY product;

-- only showing the RPG games details that have released in 2018-2020
SELECT Title, Genre, ReleaseYear, Developer
FROM Games
WHERE Genre = 'RPG'
AND ReleaseYear BETWEEN 2018 AND 2020;

-- only show the games that were not made in Japan 
SELECT Title, Genre, ReleaseYear, Developer, Code, Price
FROM Games
WHERE Code != 'JPN';
