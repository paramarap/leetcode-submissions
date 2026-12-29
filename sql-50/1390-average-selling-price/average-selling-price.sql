/* Write your T-SQL query statement below */
SELECT
    p.product_id,
    ROUND(
        COALESCE(SUM(1.00 * p.price * 1.00 * u.units) / NULLIF(SUM(1.00 * u.units), 0.00), 0.00),
        2
    ) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
    ON p.product_id = u.product_id
   AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;