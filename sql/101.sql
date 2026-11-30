-- Assignment 2 | SQL1 | Question 101 | Student B
-- Topic: How did reading volumes and severe alerts change across all countries?
-- Read the assignment description for the complete question,
-- required SQL technique, result columns, sorting, and row limit.
-- Write exactly one read-only SELECT or WITH ... SELECT statement.
-- Use unqualified table names; the notebook selects only the DWH2 schema.
-- Place your SQL query below. Keep the comments above for reference.

select 
	c.country_name, 
	coalesce(sum(ft.reading_count) filter (where dt.year_num = 2024), 0) as readings_2024,
	round(100.0 * sum(ft.severe_alert_reading_count) filter (where dt.year_num = 2024) / nullif(sum(ft.reading_count) filter (where dt.year_num = 2024), 0),2) as severe_alert_pct_2024,
	coalesce(sum(ft.reading_count) filter (where dt.year_num = 2025), 0) as readings_2025,
	round(100.0 * sum(ft.severe_alert_reading_count) filter (where dt.year_num = 2025) / nullif(sum(ft.reading_count) filter (where dt.year_num = 2025), 0),2) as severe_alert_pct_2025
from ft_param_city_month_location ft
left join dim_city c on c.city_key  = ft.city_key 
left join dim_timemonth dt on dt.month_key = ft.month_key
where dt.year_num = 2024 
    or dt.year_num = 2025
group by 1
having sum(ft.reading_count) filter (where dt.year_num = 2025) > 0
order by 4 desc, 1
limit 20