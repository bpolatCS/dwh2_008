-- Assignment 2 | SQL1 | Question 103 | Student A
-- Topic: How reliably was BlackCarbon monitored, and how many monitored days had alerts?
-- Read the assignment description for the complete question,
-- required SQL technique, result columns, sorting, and row limit.
-- Write exactly one read-only SELECT or WITH ... SELECT statement.
-- Use unqualified table names; the notebook selects only the DWH2 schema.
-- Place your SQL query below. Keep the comments above for reference.


SELECT
    c.country_name,
    c.city_name,
    dl.location_type,
    t.year_num,

    SUM(f.days_with_readings_count) AS monitored_days,

    ROUND(
        100.0 * SUM(f.days_with_readings_count)
        / NULLIF(SUM(t.days_in_month), 0), 2
    ) AS coverage_pct,

    ROUND(
        100.0 * SUM(f.alert_days_count)
        / NULLIF(SUM(f.days_with_readings_count), 0), 2
    ) AS alert_day_pct

FROM ft_param_city_month_location AS f

JOIN dim_city AS c
    ON f.city_key = c.city_key

JOIN dim_timemonth AS t
    ON f.month_key = t.month_key

JOIN dim_locationtype AS dl
    ON f.locationtype_key = dl.locationtype_key

JOIN dim_param AS p
    ON f.param_key = p.param_key

WHERE c.country_name IN ('Austria', 'Germany')
    AND t.year_num IN (2024, 2025)
    AND dl.location_type IN ('Urban', 'Industrial')
    AND p.param_name = 'BlackCarbon'

GROUP BY
    c.country_name,
    c.city_name,
    dl.location_type,
    t.year_num

ORDER BY
    c.country_name,
    c.city_name,
    dl.location_type,
    t.year_num

