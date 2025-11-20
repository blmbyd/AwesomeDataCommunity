-- Example SQLite Queries for MCP Demo
-- These queries demonstrate various operations you can perform with the demo database

-- =============================================================================
-- BASIC QUERIES
-- =============================================================================

-- 1. View all cities
SELECT * FROM cities LIMIT 5;

-- 2. View all companies
SELECT * FROM companies LIMIT 5;

-- 3. Count total records
SELECT 
    (SELECT COUNT(*) FROM cities) as total_cities,
    (SELECT COUNT(*) FROM companies) as total_companies;

-- =============================================================================
-- FILTERING QUERIES
-- =============================================================================

-- 4. Find all capital cities
SELECT city_name, country, population
FROM cities
WHERE is_capital = 1
ORDER BY population DESC;

-- 5. Find tech companies in specific industry
SELECT company_name, employees, revenue_billions
FROM companies
WHERE industry = 'Technology'
ORDER BY revenue_billions DESC;

-- 6. Cities with population over 5 million
SELECT city_name, country, population
FROM cities
WHERE population > 5000000
ORDER BY population DESC;

-- 7. Public companies only
SELECT company_name, industry, revenue_billions
FROM companies
WHERE is_public = 1
ORDER BY revenue_billions DESC;

-- =============================================================================
-- AGGREGATION QUERIES
-- =============================================================================

-- 8. Cities per country
SELECT country, COUNT(*) as city_count
FROM cities
GROUP BY country
ORDER BY city_count DESC;

-- 9. Average population by continent (approximation using country)
SELECT country, AVG(population) as avg_population
FROM cities
GROUP BY country;

-- 10. Companies per industry
SELECT 
    industry,
    COUNT(*) as company_count,
    SUM(employees) as total_employees,
    SUM(revenue_billions) as total_revenue
FROM companies
GROUP BY industry
ORDER BY total_revenue DESC;

-- 11. Revenue statistics by industry
SELECT 
    industry,
    COUNT(*) as companies,
    MIN(revenue_billions) as min_revenue,
    MAX(revenue_billions) as max_revenue,
    AVG(revenue_billions) as avg_revenue,
    SUM(revenue_billions) as total_revenue
FROM companies
GROUP BY industry;

-- =============================================================================
-- JOIN QUERIES
-- =============================================================================

-- 12. Companies with their city information
SELECT 
    co.company_name,
    co.industry,
    co.employees,
    c.city_name,
    c.country,
    c.population,
    c.is_capital
FROM companies co
JOIN cities c ON co.headquarters_city = c.city_name
ORDER BY co.revenue_billions DESC;

-- 13. Cities with their companies
SELECT 
    c.city_name,
    c.country,
    c.population,
    COUNT(co.company_name) as num_companies,
    SUM(co.revenue_billions) as total_revenue,
    SUM(co.employees) as total_employees
FROM cities c
LEFT JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country, c.population
HAVING num_companies > 0
ORDER BY total_revenue DESC;

-- 14. Tech hubs (cities with multiple companies)
SELECT 
    c.city_name,
    c.country,
    c.population,
    COUNT(co.company_name) as num_companies,
    GROUP_CONCAT(co.company_name, ', ') as companies
FROM cities c
JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country, c.population
HAVING num_companies > 1
ORDER BY num_companies DESC;

-- =============================================================================
-- ANALYTICAL QUERIES
-- =============================================================================

-- 15. Revenue per capita by city
SELECT 
    c.city_name,
    c.country,
    c.population,
    SUM(co.revenue_billions) as total_revenue,
    ROUND(SUM(co.revenue_billions) * 1000000000.0 / c.population, 2) as revenue_per_capita
FROM cities c
JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country, c.population
ORDER BY revenue_per_capita DESC;

-- 16. Company density (companies per million people)
SELECT 
    c.city_name,
    c.country,
    c.population,
    COUNT(co.company_name) as num_companies,
    ROUND(COUNT(co.company_name) * 1000000.0 / c.population, 2) as companies_per_million
FROM cities c
JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country, c.population
ORDER BY companies_per_million DESC;

-- 17. Timeline analysis - companies by founding decade
SELECT 
    (founded_year / 10) * 10 as decade,
    COUNT(*) as companies_founded,
    AVG(revenue_billions) as avg_revenue,
    AVG(employees) as avg_employees
FROM companies
WHERE founded_year IS NOT NULL
GROUP BY decade
ORDER BY decade;

-- 18. Geographic distribution of industries
SELECT 
    co.industry,
    COUNT(DISTINCT co.headquarters_city) as num_cities,
    COUNT(DISTINCT c.country) as num_countries,
    SUM(co.employees) as total_employees
FROM companies co
JOIN cities c ON co.headquarters_city = c.city_name
GROUP BY co.industry
ORDER BY total_employees DESC;

-- =============================================================================
-- ADVANCED QUERIES WITH SUBQUERIES
-- =============================================================================

-- 19. Companies above industry average revenue
SELECT 
    co.company_name,
    co.industry,
    co.revenue_billions,
    (SELECT AVG(revenue_billions) 
     FROM companies 
     WHERE industry = co.industry) as industry_avg
FROM companies co
WHERE co.revenue_billions > (
    SELECT AVG(revenue_billions)
    FROM companies
    WHERE industry = co.industry
)
ORDER BY co.industry, co.revenue_billions DESC;

-- 20. Cities with above-average company concentration
SELECT 
    c.city_name,
    c.country,
    COUNT(co.company_name) as num_companies
FROM cities c
JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country
HAVING num_companies > (
    SELECT AVG(company_count)
    FROM (
        SELECT COUNT(*) as company_count
        FROM cities c2
        JOIN companies co2 ON c2.city_name = co2.headquarters_city
        GROUP BY c2.city_name
    )
);

-- =============================================================================
-- WINDOW FUNCTIONS (SQLite 3.25+)
-- =============================================================================

-- 21. Rank companies by revenue within each industry
SELECT 
    company_name,
    industry,
    revenue_billions,
    RANK() OVER (PARTITION BY industry ORDER BY revenue_billions DESC) as industry_rank
FROM companies
ORDER BY industry, industry_rank;

-- 22. Running total of employees by industry
SELECT 
    company_name,
    industry,
    employees,
    SUM(employees) OVER (PARTITION BY industry ORDER BY employees DESC) as running_total
FROM companies
ORDER BY industry, employees DESC;

-- 23. Compare each city to the average in its country
SELECT 
    city_name,
    country,
    population,
    AVG(population) OVER (PARTITION BY country) as country_avg_pop,
    population - AVG(population) OVER (PARTITION BY country) as diff_from_avg
FROM cities
ORDER BY country, population DESC;

-- =============================================================================
-- PRACTICAL BUSINESS QUERIES
-- =============================================================================

-- 24. Market leaders - top company per industry
SELECT 
    industry,
    company_name,
    revenue_billions,
    employees
FROM (
    SELECT 
        industry,
        company_name,
        revenue_billions,
        employees,
        ROW_NUMBER() OVER (PARTITION BY industry ORDER BY revenue_billions DESC) as rn
    FROM companies
)
WHERE rn = 1
ORDER BY revenue_billions DESC;

-- 25. Investment targets - companies with high revenue but low employee count
SELECT 
    company_name,
    industry,
    revenue_billions,
    employees,
    ROUND(revenue_billions * 1000.0 / employees, 2) as revenue_per_employee_millions
FROM companies
WHERE employees > 0
ORDER BY revenue_per_employee_millions DESC
LIMIT 10;

-- 26. Geographic expansion opportunities
SELECT 
    c.city_name,
    c.country,
    c.population,
    c.is_capital,
    COUNT(co.company_name) as existing_companies,
    CASE 
        WHEN COUNT(co.company_name) = 0 THEN 'Untapped market'
        WHEN COUNT(co.company_name) < 3 THEN 'Growing market'
        ELSE 'Saturated market'
    END as market_status
FROM cities c
LEFT JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country, c.population, c.is_capital
ORDER BY c.population DESC;

-- =============================================================================
-- DATA QUALITY QUERIES
-- =============================================================================

-- 27. Check for missing data
SELECT 
    'cities' as table_name,
    COUNT(*) as total_rows,
    SUM(CASE WHEN latitude IS NULL THEN 1 ELSE 0 END) as missing_latitude,
    SUM(CASE WHEN longitude IS NULL THEN 1 ELSE 0 END) as missing_longitude,
    SUM(CASE WHEN population IS NULL THEN 1 ELSE 0 END) as missing_population
FROM cities
UNION ALL
SELECT 
    'companies',
    COUNT(*),
    SUM(CASE WHEN headquarters_latitude IS NULL THEN 1 ELSE 0 END),
    SUM(CASE WHEN headquarters_longitude IS NULL THEN 1 ELSE 0 END),
    SUM(CASE WHEN revenue_billions IS NULL THEN 1 ELSE 0 END)
FROM companies;

-- 28. Data validation - check for duplicates
SELECT 
    city_name, 
    country, 
    COUNT(*) as duplicate_count
FROM cities
GROUP BY city_name, country
HAVING COUNT(*) > 1;

-- =============================================================================
-- EXPORT QUERIES
-- =============================================================================

-- 29. Create CSV export query
SELECT 
    c.city_name,
    c.country,
    c.population,
    COUNT(co.company_name) as company_count,
    COALESCE(SUM(co.revenue_billions), 0) as total_revenue,
    COALESCE(SUM(co.employees), 0) as total_employees
FROM cities c
LEFT JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country, c.population
ORDER BY total_revenue DESC;

-- 30. Summary statistics for reporting
SELECT 
    'Summary Statistics' as report_section,
    COUNT(DISTINCT c.city_name) as unique_cities,
    COUNT(DISTINCT c.country) as unique_countries,
    COUNT(DISTINCT co.company_name) as unique_companies,
    COUNT(DISTINCT co.industry) as unique_industries,
    SUM(c.population) as total_population,
    SUM(co.revenue_billions) as total_revenue,
    SUM(co.employees) as total_employees
FROM cities c
CROSS JOIN companies co;
