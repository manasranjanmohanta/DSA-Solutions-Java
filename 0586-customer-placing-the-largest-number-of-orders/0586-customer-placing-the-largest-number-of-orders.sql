/* Write your PL/SQL query statement below */
-- WITH CTE AS (
--     SELECT 
--         customer_number,
--         DENSE_RANK() OVER (
--             ORDER BY COUNT(order_number) DESC
--         ) AS rank
--     FROM Orders
--     GROUP BY customer_number
-- )
-- SELECT customer_number
-- FROM CTE
-- WHERE rank = 1;

SELECT customer_number FROM (
    SELECT customer_number
    FROM Orders
    GROUP BY customer_number
    ORDER BY COUNT(order_number) DESC
)
WHERE ROWNUM = 1;