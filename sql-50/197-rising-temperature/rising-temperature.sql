/* Write your T-SQL query statement below */

SELECT
id AS Id
FROM (
SELECT *,
LAG(temperature) OVER(ORDER BY recordDate ASC) AS prev_temp,
LAG(recordDate) OVER(ORDER BY recordDate ASC) AS prev_date
FROM Weather)t
WHERE temperature - prev_temp > 0 AND DATEDIFF(Day, prev_date, recordDate) = 1