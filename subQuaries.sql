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
