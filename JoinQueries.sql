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
