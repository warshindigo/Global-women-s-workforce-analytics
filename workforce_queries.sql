
-- 1. Total workforce by year
SELECT
    year,
    SUM(total_female_workforce) AS total_workforce
FROM female_workforce
GROUP BY year
ORDER BY year;

-- 2. Top 10 countries for a selected year
SELECT
    country,
    total_female_workforce
FROM female_workforce
WHERE year = (SELECT MAX(year) FROM female_workforce)
ORDER BY total_female_workforce DESC
LIMIT 10;

-- 3. Average workforce by age group
SELECT
    AVG(age_15_24) AS age_15_24,
    AVG(age_25_34) AS age_25_34,
    AVG(age_35_44) AS age_35_44,
    AVG(age_45_54) AS age_45_54,
    AVG(age_55_64) AS age_55_64,
    AVG(age_65_plus) AS age_65_plus
FROM female_workforce;

-- 4. Country comparison
SELECT
    country,
    year,
    total_female_workforce
FROM female_workforce
ORDER BY total_female_workforce DESC;
