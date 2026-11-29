/* Write your T-SQL query statement below */
SELECT
machine_id,
ROUND(run_time / count * 2, 3) AS processing_time
FROM (SELECT
machine_id,
SUM(
    CASE
        WHEN activity_type = 'start' THEN timestamp * -1
        ELSE timestamp
    END) AS run_time,
COUNT(*) AS count
FROM Activity
GROUP BY machine_id
)t