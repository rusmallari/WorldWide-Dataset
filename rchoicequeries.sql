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
