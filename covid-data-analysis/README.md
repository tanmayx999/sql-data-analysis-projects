# COVID-19 Public Health Data Analysis

**Tool:** MySQL &nbsp;|&nbsp; **Domain:** Public Health &nbsp;|&nbsp; **Queries:** 15

An end-to-end SQL project analysing COVID-19 spread, fatality, and vaccination data across 10 countries — covering trend analysis, normalised comparisons, and wave detection.

---

## Schema

```
countries
    └── covid_stats (daily records per country)
```

### Tables
| Table | Description |
|---|---|
| `countries` | Country details — name, continent, population |
| `covid_stats` | Daily records — new cases, deaths, recoveries, vaccinations |

---

## Business Questions Answered

1. What are the total cases, deaths, and vaccinations per country?
2. What is the monthly case and death trend per country?
3. What is the 7-day rolling average of new cases?
4. How do countries rank globally by total cases?
5. Which countries had the highest cases per million population?
6. What is the vaccination rate as a % of population?
7. Which month had the highest global cases?
8. What was the month-over-month change in global cases?
9. How does each continent compare in total cases and fatality rate?
10. Which countries had the highest death-to-case ratio?
11. What does the cumulative case curve look like for India?
12. Is there a correlation between vaccination rate and fatality rate?
13. What was the peak single-day case count per country?
14. Which countries showed signs of a second wave?
15. Full summary dashboard — all key metrics in one query

---

## Key SQL Techniques Used

| Technique | Used In |
|---|---|
| 7-day Rolling Average | `AVG() OVER (ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)` |
| Cumulative SUM | Running total of cases over time |
| DENSE_RANK() | Global country ranking by cases |
| LAG() | Month-over-month case change % |
| PARTITION BY | Per-country window calculations |
| NULLIF() | Safe division (avoid divide-by-zero) |
| CASE WHEN | Vaccination tier, wave status classification |
| Normalisation | Cases per million for fair cross-country comparison |
| CTEs | Monthly aggregation before window function |

---

## Sample Queries & Insights

**7-day rolling average — the most important query in this project:**
```sql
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
```

**Cases per million — fair country comparison:**
```sql
SELECT
    c.country_name,
    ROUND(SUM(cs.new_cases) * 1000000.0 / c.population, 2) AS cases_per_million
FROM covid_stats cs
JOIN countries c ON cs.country_id = c.country_id
GROUP BY c.country_id, c.country_name, c.population
ORDER BY cases_per_million DESC;
```

> **Insight:** Raw case counts favour large-population countries like India and USA. Normalising to cases per million gives a fairer picture of how badly each country was actually affected relative to its size.

---

## How to Run

1. Open MySQL Workbench
2. Open `covid_data_analysis.sql`
3. Run the full file — it creates the database, tables, inserts data, and runs all 15 queries
