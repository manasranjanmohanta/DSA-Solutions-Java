/* Write your PL/SQL query statement below */

SELECT S.name
FROM SalesPerson S
LEFT JOIN (
    SELECT O.order_id, O.sales_id
    FROM Orders O
    INNER JOIN Company C
    ON O.com_id = C.com_id AND C.name = 'RED'
) A
ON S.sales_id = A.sales_id WHERE A.order_id IS NULL;

