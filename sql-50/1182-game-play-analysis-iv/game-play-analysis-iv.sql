/* Write your T-SQL query statement below */

WITH first_play AS (
    SELECT 
        player_id, 
        MIN(event_date) AS first_login
    FROM Activity
    GROUP BY player_id
)

SELECT
ROUND(SUM(CASE WHEN DATEADD(day, 1, f.first_login) = a.event_date THEN 1.00 ELSE 0.00 END) / COUNT(*), 2) AS fraction
FROM first_play f
LEFT JOIN Activity a
ON f.player_id = a.player_id AND DATEADD(day, 1, f.first_login) = a.event_date


