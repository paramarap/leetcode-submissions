/* Write your T-SQL query statement below */

SELECT
query_name,
ROUND(SUM((rating * 1.00 / position * 1.00)) / COUNT(*), 2) quality,
ROUND(100.00 * SUM(CASE WHEN rating < 3 THEN 1 ELSE 0 END) / COUNT(*), 2) poor_query_percentage
FROM Queries
GROUP BY query_name
