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
