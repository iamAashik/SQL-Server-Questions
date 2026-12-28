/* Write your T-SQL query statement below */

WITH CTE_FIRST AS (
    SELECT 
    *,COUNT(tiv_2015) over(partition by tiv_2015) as counting,
    count(*) over (partition by lat,lon) as location
    FROM Insurance 
)
SELECT 
    round(sum(tiv_2016),2) as tiv_2016
    FROM CTE_FIRST 
where location =1 and counting >1