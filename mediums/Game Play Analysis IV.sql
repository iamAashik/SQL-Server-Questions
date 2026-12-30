with cte as (
    Select player_id,
        event_date,
        MIN(event_date) OVER (PARTITION BY player_id) AS first_login
    FROM Activity
)
Select
ROUND (
    cast(count(distinct player_id) as float)/
    (SELECT COUNT(DISTINCT player_id) FROM Activity), 2 
) as fraction
FROM cte
WHERE event_date = DATEADD(DAY, 1, first_login);