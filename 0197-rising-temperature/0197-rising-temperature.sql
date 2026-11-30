/* Write your PL/SQL query statement below */
WITH CTE AS (
    SELECT 
        id,
        recordDate AS curr_recordDate,
        temperature AS curr_temperature,
        LAG(temperature, 1) OVER(ORDER BY recordDate) AS prev_temperature,
        LAG(recordDate, 1) OVER(ORDER BY recordDate) AS prev_recordDate
    FROM Weather
)

SELECT id AS Id
FROM CTE
WHERE (curr_recordDate - prev_recordDate) = 1 AND curr_temperature > prev_temperature;