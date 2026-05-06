SELECT country.Name, ROUND(city.Population * 100.0 / country.Population, 4) as percentage FROM country
JOIN city ON country.Capital = city.ID
ORDER BY percentage
LIMIT 10;