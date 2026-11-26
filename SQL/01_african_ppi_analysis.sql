/*
African Infrastructure Investment & Private Participation Analysis
SQL Analysis

Purpose:
Use the analysis-ready SQLite database to examine the geographic,
sectoral and development-finance structure of African infrastructure
projects with private participation between 2000 and 2024.

Database: africa_ppi.db

Core tables:
    investment_records
    new_projects
    country_project_exposures
    country_summary
    wdi_panel
*/

-- ============================================================
-- 1. Which African economies attracted the most reported PPI capital?
-- ============================================================

WITH country_investment AS (
    SELECT
        country,
        SUM(investment) AS investment_usd_m,
        COUNT(DISTINCT ID) AS projects_with_reported_investment
    FROM investment_records
    WHERE investment IS NOT NULL
    GROUP BY country
),

regional_total AS (
    SELECT
        SUM(investment_usd_m) AS total_investment_usd_m
    FROM country_investment
)

SELECT
    c.country,
    ROUND(c.investment_usd_m / 1000.0, 2) AS investment_usd_bn,
    c.projects_with_reported_investment,
    ROUND(
        100.0 * c.investment_usd_m
        / r.total_investment_usd_m,
        2
    ) AS investment_share_pct
FROM country_investment AS c
CROSS JOIN regional_total AS r
ORDER BY c.investment_usd_m DESC;

-- ============================================================
-- 2. Which countries led PPI investment in each five-year period?
-- ============================================================

WITH period_country_investment AS (
    SELECT
        CASE
            WHEN IY BETWEEN 2000 AND 2004 THEN '2000-2004'
            WHEN IY BETWEEN 2005 AND 2009 THEN '2005-2009'
            WHEN IY BETWEEN 2010 AND 2014 THEN '2010-2014'
            WHEN IY BETWEEN 2015 AND 2019 THEN '2015-2019'
            WHEN IY BETWEEN 2020 AND 2024 THEN '2020-2024'
        END AS investment_period,
        country,
        SUM(investment) AS investment_usd_m
    FROM investment_records
    WHERE investment IS NOT NULL
    GROUP BY investment_period, country
),

ranked_countries AS (
    SELECT
        investment_period,
        country,
        investment_usd_m,
        RANK() OVER (
            PARTITION BY investment_period
            ORDER BY investment_usd_m DESC
        ) AS investment_rank
    FROM period_country_investment
)

SELECT
    investment_period,
    investment_rank,
    country,
    ROUND(investment_usd_m / 1000.0, 2) AS investment_usd_bn
FROM ranked_countries
WHERE investment_rank <= 5
ORDER BY
    investment_period,
    investment_rank;

-- ============================================================
-- 3. How does development-finance participation vary by income?
-- ============================================================

SELECT
    income,
    COUNT(*) AS project_exposures,

    SUM(
        CASE
            WHEN MLS = 'With MLS' THEN 1
            ELSE 0
        END
    ) AS multilateral_supported,

    SUM(
        CASE
            WHEN BS = 'With BLS' THEN 1
            ELSE 0
        END
    ) AS bilateral_supported,

    SUM(
        CASE
            WHEN MLS = 'With MLS'
              OR BS = 'With BLS'
            THEN 1
            ELSE 0
        END
    ) AS any_supported,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN MLS = 'With MLS'
                  OR BS = 'With BLS'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(*),
        1
    ) AS support_rate_pct

FROM country_project_exposures
GROUP BY income
ORDER BY support_rate_pct DESC;

-- ============================================================
-- 4. Which infrastructure sectors receive development-finance support?
-- ============================================================

SELECT
    sector,
    COUNT(*) AS projects,

    SUM(
        CASE
            WHEN MLS = 'With MLS'
              OR BS = 'With BLS'
            THEN 1
            ELSE 0
        END
    ) AS supported_projects,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN MLS = 'With MLS'
                  OR BS = 'With BLS'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(*),
        1
    ) AS support_rate_pct

FROM new_projects
GROUP BY sector
ORDER BY support_rate_pct DESC;

-- ============================================================
-- 5. Which countries combine higher infrastructure need
--    with comparatively low historical PPI intensity?
-- ============================================================

SELECT
    ppi_country,
    ROUND(core_access_gap, 2) AS core_access_gap,
    ROUND(electricity_deficit_pct, 1) AS electricity_deficit_pct,
    ROUND(digital_deficit_pct, 1) AS digital_deficit_pct,
    ROUND(ppi_per_capita_usd, 2) AS cumulative_ppi_per_capita_usd,
    ROUND(ppi_usd_bn, 2) AS cumulative_ppi_usd_bn,
    CAST(distinct_project_exposures AS INTEGER) AS project_exposures
FROM country_summary
WHERE ppi_need_typology = 'Higher need / lower PPI'
ORDER BY core_access_gap DESC;


-- ============================================================
-- 6. How does historical PPI intensity compare with
--    countries' 2024 economic and infrastructure context?
-- ============================================================

WITH country_ppi AS (
    SELECT
        country,
        SUM(investment) AS cumulative_ppi_usd_m
    FROM investment_records
    WHERE investment IS NOT NULL
    GROUP BY country
),

wdi_2024 AS (
    SELECT
        ppi_country,
        population,
        gdp_per_capita_usd,
        electricity_access_pct,
        internet_use_pct
    FROM wdi_panel
    WHERE year = 2024
)

SELECT
    w.ppi_country,

    ROUND(
        COALESCE(p.cumulative_ppi_usd_m, 0) / 1000.0,
        2
    ) AS cumulative_ppi_usd_bn,

    ROUND(
        COALESCE(p.cumulative_ppi_usd_m, 0)
        * 1000000.0 / w.population,
        2
    ) AS cumulative_ppi_per_capita_usd,

    ROUND(
        w.gdp_per_capita_usd,
        0
    ) AS gdp_per_capita_usd,

    ROUND(
        w.electricity_access_pct,
        1
    ) AS electricity_access_pct,

    ROUND(
        w.internet_use_pct,
        1
    ) AS internet_use_pct

FROM wdi_2024 AS w

LEFT JOIN country_ppi AS p
    ON w.ppi_country = p.country

ORDER BY cumulative_ppi_per_capita_usd DESC;


-- ============================================================
-- 7. How concentrated is reported PPI capital across countries?
-- ============================================================

WITH country_investment AS (
    SELECT
        country,
        SUM(investment) AS investment_usd_m
    FROM investment_records
    WHERE investment IS NOT NULL
    GROUP BY country
),

ranked_investment AS (
    SELECT
        country,
        investment_usd_m,

        RANK() OVER (
            ORDER BY investment_usd_m DESC
        ) AS investment_rank,

        SUM(investment_usd_m) OVER (
            ORDER BY investment_usd_m DESC
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS cumulative_investment_usd_m,

        SUM(investment_usd_m) OVER ()
            AS total_investment_usd_m

    FROM country_investment
)

SELECT
    investment_rank,
    country,
    ROUND(
        investment_usd_m / 1000.0,
        2
    ) AS investment_usd_bn,

    ROUND(
        100.0 * investment_usd_m
        / total_investment_usd_m,
        2
    ) AS investment_share_pct,

    ROUND(
        100.0 * cumulative_investment_usd_m
        / total_investment_usd_m,
        2
    ) AS cumulative_investment_share_pct

FROM ranked_investment
ORDER BY investment_rank;

/*
============================================================
SQL ANALYTICAL SUMMARY
============================================================

The SQL analysis confirms several core findings from the broader study:

1. Reported PPI capital is geographically concentrated.
   South Africa accounts for approximately 20.4% of reported
   commitments, while the top five economies account for 58.0%
   and the top ten for 75.1%.

2. The leading destinations for PPI capital have changed over time.
   Morocco led during 2000-2004, Algeria during 2005-2009,
   South Africa during 2010-2014 and 2015-2019, and Egypt
   during 2020-2024.

3. Development-finance participation is substantially more
   prevalent in lower-income markets. Approximately 55.0% of
   country-project exposures in low-income economies receive
   multilateral and/or bilateral support, compared with 22.9%
   in upper-middle-income economies.

4. Development-finance participation also differs by sector.
   Approximately 50.3% of new energy projects receive
   multilateral and/or bilateral support, compared with lower
   rates in ICT, transport, and water and sewerage.

5. Nineteen economies combine above-median infrastructure-access
   need with below-median cumulative PPI per capita, identifying
   potential PPI alignment gaps rather than monetary financing gaps.

6. Normalizing cumulative PPI by population substantially changes
   the country ranking, illustrating why absolute investment
   volumes alone provide an incomplete picture of private
   infrastructure participation.
*/