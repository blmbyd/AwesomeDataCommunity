-- SQL Query Examples for Copilot Optimization Demo
-- These queries demonstrate common scenarios that can be improved by GitHub Copilot

-- =============================================================================
-- Example 1: Basic Query (Can be optimized with better indexing suggestions)
-- =============================================================================
-- Problem: This query might be slow on large datasets without proper indexing
SELECT city_name, country, population
FROM cities
WHERE population > 1000000
ORDER BY population DESC;

-- Copilot can suggest: Add index on population column
-- CREATE INDEX idx_cities_population ON cities(population);


-- =============================================================================
-- Example 2: N+1 Query Problem
-- =============================================================================
-- Problem: Inefficient query that could benefit from JOIN optimization
SELECT c.city_name, c.country,
       (SELECT COUNT(*) FROM companies WHERE headquarters_city = c.city_name) as company_count
FROM cities c
WHERE c.is_capital = true;

-- Copilot can suggest optimized version with LEFT JOIN:
-- SELECT c.city_name, c.country, COUNT(comp.company_name) as company_count
-- FROM cities c
-- LEFT JOIN companies comp ON comp.headquarters_city = c.city_name
-- WHERE c.is_capital = true
-- GROUP BY c.city_name, c.country;


-- =============================================================================
-- Example 3: Missing WHERE clause optimization
-- =============================================================================
-- Problem: Query without proper filtering, scanning entire table
SELECT city_name, latitude, longitude, population
FROM cities
ORDER BY population DESC
LIMIT 10;

-- Copilot can suggest: Add WHERE clause to reduce dataset if applicable
-- Or suggest materialized view for frequently accessed queries


-- =============================================================================
-- Example 4: Inefficient LIKE query
-- =============================================================================
-- Problem: Leading wildcard prevents index usage
SELECT company_name, industry, revenue_billions
FROM companies
WHERE company_name LIKE '%Tech%';

-- Copilot can suggest: Full-text search or alternative approaches
-- CREATE FULLTEXT INDEX idx_company_name_fulltext ON companies(company_name);
-- SELECT company_name, industry, revenue_billions
-- FROM companies
-- WHERE MATCH(company_name) AGAINST('Tech' IN NATURAL LANGUAGE MODE);


-- =============================================================================
-- Example 5: Query with OR conditions (can be optimized with UNION)
-- =============================================================================
-- Problem: OR conditions may prevent optimal index usage
SELECT city_name, country, population
FROM cities
WHERE country = 'USA' OR country = 'Canada' OR country = 'Mexico';

-- Copilot can suggest: Use IN clause for better optimization
-- SELECT city_name, country, population
-- FROM cities
-- WHERE country IN ('USA', 'Canada', 'Mexico');


-- =============================================================================
-- Example 6: Aggregation without proper grouping optimization
-- =============================================================================
-- Problem: Complex aggregation that could benefit from optimization
SELECT country, 
       COUNT(*) as city_count,
       AVG(population) as avg_population,
       MAX(elevation_m) as max_elevation
FROM cities
GROUP BY country
HAVING COUNT(*) > 1
ORDER BY city_count DESC;

-- Copilot can suggest: Composite index for better performance
-- CREATE INDEX idx_cities_country_pop_elev ON cities(country, population, elevation_m);


-- =============================================================================
-- Example 7: Subquery that can be converted to JOIN
-- =============================================================================
-- Problem: Correlated subquery is inefficient
SELECT c.company_name, c.headquarters_city, c.employees
FROM companies c
WHERE c.employees > (
    SELECT AVG(employees)
    FROM companies
    WHERE industry = c.industry
)
ORDER BY c.employees DESC;

-- Copilot can suggest: Use window functions or JOIN with CTE
-- WITH industry_avg AS (
--     SELECT industry, AVG(employees) as avg_employees
--     FROM companies
--     GROUP BY industry
-- )
-- SELECT c.company_name, c.headquarters_city, c.employees
-- FROM companies c
-- JOIN industry_avg ia ON c.industry = ia.industry
-- WHERE c.employees > ia.avg_employees
-- ORDER BY c.employees DESC;


-- =============================================================================
-- Example 8: Query with multiple JOIN that needs optimization
-- =============================================================================
-- Problem: Multiple joins without proper index strategy
SELECT 
    ci.city_name,
    ci.country,
    ci.population,
    co.company_name,
    co.industry,
    co.revenue_billions
FROM cities ci
LEFT JOIN companies co ON ci.city_name = co.headquarters_city
WHERE ci.population > 5000000
ORDER BY ci.population DESC, co.revenue_billions DESC;

-- Copilot can suggest: Add composite indexes
-- CREATE INDEX idx_cities_city_pop ON cities(city_name, population);
-- CREATE INDEX idx_companies_city_rev ON companies(headquarters_city, revenue_billions);


-- =============================================================================
-- Example 9: Date range query that needs optimization
-- =============================================================================
-- Problem: Query with date calculations in WHERE clause
SELECT company_name, founded_year, employees
FROM companies
WHERE YEAR(CURRENT_DATE) - founded_year > 30;

-- Copilot can suggest: Rewrite to avoid function on column
-- SELECT company_name, founded_year, employees
-- FROM companies
-- WHERE founded_year < YEAR(CURRENT_DATE) - 30;


-- =============================================================================
-- Example 10: Complex query for statistics
-- =============================================================================
-- Problem: Multiple passes over data for different aggregations
SELECT 
    'Total Cities' as metric,
    COUNT(*) as value
FROM cities
UNION ALL
SELECT 
    'Average Population',
    AVG(population)
FROM cities
UNION ALL
SELECT 
    'Total Companies',
    COUNT(*)
FROM companies;

-- Copilot can suggest: Use single query with conditional aggregation
-- SELECT 
--     COUNT(DISTINCT c.city_name) as total_cities,
--     AVG(c.population) as avg_population,
--     COUNT(DISTINCT co.company_name) as total_companies
-- FROM cities c
-- CROSS JOIN companies co;


-- =============================================================================
-- Practice Queries for Demo
-- =============================================================================

-- Query 1: Find cities with companies
SELECT c.city_name, c.country, COUNT(co.company_name) as num_companies
FROM cities c
INNER JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country
HAVING COUNT(co.company_name) > 1;

-- Query 2: Calculate revenue density by city
SELECT 
    co.headquarters_city,
    SUM(co.revenue_billions) as total_revenue,
    c.population,
    ROUND(SUM(co.revenue_billions) / (c.population / 1000000), 2) as revenue_per_million_people
FROM companies co
JOIN cities c ON co.headquarters_city = c.city_name
GROUP BY co.headquarters_city, c.population
ORDER BY revenue_per_million_people DESC;

-- Query 3: Find oldest companies in capital cities
SELECT co.company_name, co.founded_year, c.city_name, c.country
FROM companies co
JOIN cities c ON co.headquarters_city = c.city_name
WHERE c.is_capital = true
ORDER BY co.founded_year ASC
LIMIT 5;
