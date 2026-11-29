/* Write your T-SQL query statement below */
SELECT
e.name,
b.bonus
FROM Employee AS e
LEFT JOIN Bonus AS b ON e.empId = b.empId
WHERE NOT(bonus >= 1000) OR bonus IS NULL