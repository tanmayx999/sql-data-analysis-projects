-- ============================================================
--  PROJECT 2: COVID-19 PUBLIC HEALTH DATA ANALYSIS
--  Tool: MySQL | Author: Tanmay | For: Data Analyst Portfolio
-- ============================================================

-- ─────────────────────────────────────────
--  SECTION 1: DATABASE & TABLE SETUP
-- ─────────────────────────────────────────

CREATE DATABASE IF NOT EXISTS covid_db;
USE covid_db;

-- Countries reference table
CREATE TABLE countries (
    country_id      INT PRIMARY KEY AUTO_INCREMENT,
    country_name    VARCHAR(100) NOT NULL,
    continent       VARCHAR(50),
    population      BIGINT
);

-- Daily COVID statistics per country
CREATE TABLE covid_stats (
    stat_id         INT PRIMARY KEY AUTO_INCREMENT,
    country_id      INT,
    report_date     DATE NOT NULL,
    new_cases       INT DEFAULT 0,
    new_deaths      INT DEFAULT 0,
    new_recoveries  INT DEFAULT 0,
    vaccinations    BIGINT DEFAULT 0,
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
);


-- ─────────────────────────────────────────
--  SECTION 2: SAMPLE DATA
-- ─────────────────────────────────────────

INSERT INTO countries (country_name, continent, population) VALUES
('India',          'Asia',          1417000000),
('United States',  'North America',  331000000),
('Brazil',         'South America',  215000000),
('Germany',        'Europe',          84000000),
('United Kingdom', 'Europe',          68000000),
('France',         'Europe',          68000000),
('Russia',         'Europe',         144000000),
('Japan',          'Asia',           125000000),
('South Africa',   'Africa',          60000000),
('Australia',      'Oceania',         26000000);

-- Sample data: daily stats for Jan–Jun 2022 (condensed representative rows)
INSERT INTO covid_stats (country_id, report_date, new_cases, new_deaths, new_recoveries, vaccinations) VALUES
-- India
(1, '2022-01-01', 27553, 284, 8891, 800000),
(1, '2022-01-15', 264202, 602, 98736, 1200000),
(1, '2022-02-01', 234281, 893, 196024, 1400000),
(1, '2022-02-15', 67084, 1311, 219750, 1500000),
(1, '2022-03-01', 8013, 188, 16741, 1600000),
(1, '2022-03-15', 1761, 66, 5399, 1700000),
(1, '2022-04-01', 1635, 214, 2041, 1800000),
(1, '2022-04-15', 1150, 160, 1456, 1900000),
(1, '2022-05-01', 3157, 36, 2470, 2000000),
(1, '2022-05-15', 2685, 21, 2316, 2100000),
(1, '2022-06-01', 4518, 38, 3623, 2200000),
(1, '2022-06-15', 9062, 22, 6481, 2300000),
-- United States
(2, '2022-01-01', 488376, 1281, 0, 1000000),
(2, '2022-01-15', 800000, 1800, 0, 1200000),
(2, '2022-02-01', 318291, 2247, 0, 1300000),
(2, '2022-02-15', 134053, 2534, 0, 1350000),
(2, '2022-03-01', 30682, 1348, 0, 1400000),
(2, '2022-03-15', 33014, 987, 0, 1450000),
(2, '2022-04-01', 31877, 663, 0, 1500000),
(2, '2022-04-15', 54000, 501, 0, 1550000),
(2, '2022-05-01', 62000, 489, 0, 1600000),
(2, '2022-05-15', 110000, 427, 0, 1650000),
(2, '2022-06-01', 120000, 380, 0, 1700000),
(2, '2022-06-15', 98000, 321, 0, 1750000),
-- Brazil
(3, '2022-01-01', 47062, 168, 43211, 700000),
(3, '2022-01-15', 119513, 382, 101234, 750000),
(3, '2022-02-01', 196832, 803, 168034, 800000),
(3, '2022-02-15', 152621, 977, 137891, 850000),
(3, '2022-03-01', 54498, 623, 51234, 900000),
(3, '2022-03-15', 29876, 334, 27654, 950000),
(3, '2022-04-01', 22345, 189, 20112, 980000),
(3, '2022-04-15', 17654, 156, 15789, 990000),
(3, '2022-05-01', 23678, 178, 21456, 1000000),
(3, '2022-05-15', 31245, 201, 28901, 1050000),
(3, '2022-06-01', 48901, 267, 44321, 1100000),
(3, '2022-06-15', 61234, 312, 55678, 1150000),
-- Germany
(4, '2022-01-01', 44927, 302, 37823, 400000),
(4, '2022-01-15', 64340, 430, 54321, 420000),
(4, '2022-02-01', 218515, 225, 198456, 450000),
(4, '2022-02-15', 247460, 267, 225678, 460000),
(4, '2022-03-01', 261330, 248, 238901, 470000),
(4, '2022-03-15', 213000, 273, 195678, 480000),
(4, '2022-04-01', 133900, 239, 121345, 490000),
(4, '2022-04-15', 75600, 194, 68901, 500000),
(4, '2022-05-01', 43200, 142, 39456, 510000),
(4, '2022-05-15', 24000, 98, 21789, 520000),
(4, '2022-06-01', 62000, 115, 56789, 530000),
(4, '2022-06-15', 84000, 163, 76543, 540000),
-- United Kingdom
(5, '2022-01-01', 162572, 256, 0, 300000),
(5, '2022-01-15', 100156, 298, 0, 320000),
(5, '2022-02-01', 51432, 209, 0, 340000),
(5, '2022-02-15', 42000, 178, 0, 350000),
(5, '2022-03-01', 78900, 167, 0, 360000),
(5, '2022-03-15', 102400, 156, 0, 370000),
(5, '2022-04-01', 139900, 145, 0, 380000),
(5, '2022-04-15', 162000, 134, 0, 390000),
(5, '2022-05-01', 43200, 89, 0, 400000),
(5, '2022-05-15', 16400, 67, 0, 410000),
(5, '2022-06-01', 14200, 54, 0, 420000),
(5, '2022-06-15', 11900, 48, 0, 430000),
-- Japan
(8, '2022-01-01', 577, 3, 503, 50000),
(8, '2022-01-15', 25890, 28, 23456, 80000),
(8, '2022-02-01', 96774, 167, 87654, 100000),
(8, '2022-02-15', 89521, 234, 81234, 120000),
(8, '2022-03-01', 54382, 189, 49123, 140000),
(8, '2022-03-15', 47812, 178, 43210, 150000),
(8, '2022-04-01', 37821, 145, 34210, 160000),
(8, '2022-04-15', 42000, 98, 38901, 170000),
(8, '2022-05-01', 24000, 56, 21789, 180000),
(8, '2022-05-15', 35000, 71, 31890, 190000),
(8, '2022-06-01', 87000, 132, 78901, 200000),
(8, '2022-06-15', 95000, 178, 86543, 210000),
-- South Africa
(9, '2022-01-01', 19842, 78, 14321, 30000),
(9, '2022-01-15', 25678, 143, 18901, 35000),
(9, '2022-02-01', 7821, 276, 6543, 40000),
(9, '2022-02-15', 3234, 189, 2890, 42000),
(9, '2022-03-01', 1456, 89, 1234, 45000),
(9, '2022-03-15', 987, 56, 876, 47000),
(9, '2022-04-01', 876, 45, 789, 48000),
(9, '2022-04-15', 1234, 51, 1101, 49000),
(9, '2022-05-01', 2345, 67, 2100, 50000),
(9, '2022-05-15', 5678, 89, 5100, 51000),
(9, '2022-06-01', 8901, 112, 7980, 52000),
(9, '2022-06-15', 12345, 145, 11000, 53000);


-- ─────────────────────────────────────────
--  SECTION 3: ANALYSIS QUERIES
-- ─────────────────────────────────────────

-- ── Q1: Total cases, deaths, and vaccinations by country ──────────────────
SELECT
    c.country_name,
    c.continent,
    SUM(cs.new_cases)      AS total_cases,
    SUM(cs.new_deaths)     AS total_deaths,
    SUM(cs.vaccinations)   AS total_vaccinations,
    ROUND(
        SUM(cs.new_deaths) * 100.0 / NULLIF(SUM(cs.new_cases), 0), 2
    )                      AS case_fatality_rate_pct
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, c.continent
ORDER BY total_cases DESC;


-- ── Q2: Monthly new cases trend per country ───────────────────────────────
SELECT
    c.country_name,
    DATE_FORMAT(cs.report_date, '%Y-%m')        AS month,
    SUM(cs.new_cases)                           AS monthly_cases,
    SUM(cs.new_deaths)                          AS monthly_deaths
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, DATE_FORMAT(cs.report_date, '%Y-%m')
ORDER BY c.country_name, month;


-- ── Q3: 7-day rolling average of new cases (per country) ──────────────────
-- Rolling average using window function — key interview query!
SELECT
    c.country_name,
    cs.report_date,
    cs.new_cases,
    ROUND(
        AVG(cs.new_cases) OVER (
            PARTITION BY cs.country_id
            ORDER BY cs.report_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ), 0
    ) AS rolling_7day_avg_cases
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
ORDER BY c.country_name, cs.report_date;


-- ── Q4: Rank countries by total cases using DENSE_RANK ────────────────────
SELECT
    c.country_name,
    c.continent,
    SUM(cs.new_cases) AS total_cases,
    DENSE_RANK() OVER (ORDER BY SUM(cs.new_cases) DESC) AS global_rank
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, c.continent
ORDER BY global_rank;


-- ── Q5: Cases per million population (normalised comparison) ──────────────
SELECT
    c.country_name,
    c.population,
    SUM(cs.new_cases)                                         AS total_cases,
    ROUND(SUM(cs.new_cases) * 1000000.0 / c.population, 2)  AS cases_per_million
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, c.population
ORDER BY cases_per_million DESC;


-- ── Q6: Vaccination progress as % of population ───────────────────────────
SELECT
    c.country_name,
    c.population,
    SUM(cs.vaccinations)                                         AS total_vaccinations,
    ROUND(SUM(cs.vaccinations) * 100.0 / c.population, 2)      AS vaccination_rate_pct
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, c.population
ORDER BY vaccination_rate_pct DESC;


-- ── Q7: Month with highest cases globally ─────────────────────────────────
SELECT
    DATE_FORMAT(report_date, '%Y-%m') AS month,
    SUM(new_cases)                    AS global_cases,
    SUM(new_deaths)                   AS global_deaths
FROM covid_stats
GROUP BY DATE_FORMAT(report_date, '%Y-%m')
ORDER BY global_cases DESC
LIMIT 5;


-- ── Q8: Month-over-month change in cases using LAG() ──────────────────────
WITH monthly_global AS (
    SELECT
        DATE_FORMAT(report_date, '%Y-%m')  AS month,
        SUM(new_cases)                     AS total_cases
    FROM covid_stats
    GROUP BY DATE_FORMAT(report_date, '%Y-%m')
)
SELECT
    month,
    total_cases,
    LAG(total_cases) OVER (ORDER BY month)   AS prev_month_cases,
    total_cases - LAG(total_cases) OVER (ORDER BY month) AS case_change,
    ROUND(
        (total_cases - LAG(total_cases) OVER (ORDER BY month))
        * 100.0 / NULLIF(LAG(total_cases) OVER (ORDER BY month), 0), 2
    )                                        AS mom_change_pct
FROM monthly_global
ORDER BY month;


-- ── Q9: Continent-level summary ───────────────────────────────────────────
SELECT
    c.continent,
    COUNT(DISTINCT c.country_id)           AS countries_tracked,
    SUM(cs.new_cases)                      AS total_cases,
    SUM(cs.new_deaths)                     AS total_deaths,
    ROUND(
        SUM(cs.new_deaths) * 100.0 / NULLIF(SUM(cs.new_cases), 0), 2
    )                                      AS fatality_rate_pct
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.continent
ORDER BY total_cases DESC;


-- ── Q10: Countries with highest death-to-case ratio ──────────────────────
SELECT
    c.country_name,
    SUM(cs.new_cases)  AS total_cases,
    SUM(cs.new_deaths) AS total_deaths,
    ROUND(
        SUM(cs.new_deaths) * 100.0 / NULLIF(SUM(cs.new_cases), 0), 2
    ) AS fatality_rate_pct
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name
HAVING SUM(cs.new_cases) > 0
ORDER BY fatality_rate_pct DESC;


-- ── Q11: Cumulative cases over time for India ─────────────────────────────
SELECT
    cs.report_date,
    cs.new_cases,
    SUM(cs.new_cases) OVER (
        PARTITION BY cs.country_id
        ORDER BY cs.report_date
    ) AS cumulative_cases
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
WHERE c.country_name = 'India'
ORDER BY cs.report_date;


-- ── Q12: Vaccination vs death rate correlation view ───────────────────────
-- Countries with higher vaccination — do they have lower death rates?
SELECT
    c.country_name,
    ROUND(SUM(cs.vaccinations) * 100.0 / c.population, 2)        AS vaccination_pct,
    ROUND(SUM(cs.new_deaths) * 100.0 / NULLIF(SUM(cs.new_cases), 0), 2) AS fatality_pct,
    CASE
        WHEN SUM(cs.vaccinations) * 100.0 / c.population >= 30 THEN 'High Vaccination'
        WHEN SUM(cs.vaccinations) * 100.0 / c.population >= 10 THEN 'Medium Vaccination'
        ELSE 'Low Vaccination'
    END AS vaccination_tier
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, c.population
ORDER BY vaccination_pct DESC;


-- ── Q13: Peak single-day cases per country ────────────────────────────────
WITH ranked AS (
    SELECT
        cs.country_id,
        c.country_name,
        cs.report_date,
        cs.new_cases,
        RANK() OVER (PARTITION BY cs.country_id ORDER BY cs.new_cases DESC) AS rk
    FROM covid_stats cs
    JOIN countries c ON cs.country_id = c.country_id
)
SELECT country_name, report_date AS peak_date, new_cases AS peak_cases
FROM ranked
WHERE rk = 1
ORDER BY peak_cases DESC;


-- ── Q14: Countries that had a second wave (cases went up after going down) ─
-- Simplified: compare first half vs second half of available data
WITH half_data AS (
    SELECT
        cs.country_id,
        c.country_name,
        SUM(CASE WHEN cs.report_date <= '2022-03-15' THEN cs.new_cases ELSE 0 END) AS first_half_cases,
        SUM(CASE WHEN cs.report_date >  '2022-03-15' THEN cs.new_cases ELSE 0 END) AS second_half_cases
    FROM covid_stats cs
    JOIN countries c ON cs.country_id = c.country_id
    GROUP BY cs.country_id, c.country_name
)
SELECT
    country_name,
    first_half_cases,
    second_half_cases,
    CASE
        WHEN second_half_cases > first_half_cases THEN 'Second Wave Likely'
        ELSE 'Declining'
    END AS wave_status
FROM half_data
ORDER BY second_half_cases DESC;


-- ── Q15: Summary dashboard — one query to rule them all ───────────────────
SELECT
    c.country_name,
    c.continent,
    c.population,
    SUM(cs.new_cases)                                                          AS total_cases,
    SUM(cs.new_deaths)                                                         AS total_deaths,
    SUM(cs.vaccinations)                                                       AS total_vaccinations,
    ROUND(SUM(cs.new_cases) * 1000000.0 / c.population, 0)                   AS cases_per_million,
    ROUND(SUM(cs.new_deaths) * 100.0 / NULLIF(SUM(cs.new_cases), 0), 2)      AS fatality_rate_pct,
    ROUND(SUM(cs.vaccinations) * 100.0 / c.population, 2)                    AS vaccination_rate_pct,
    RANK() OVER (ORDER BY SUM(cs.new_cases) DESC)                             AS case_rank
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, c.continent, c.population
ORDER BY total_cases DESC;
