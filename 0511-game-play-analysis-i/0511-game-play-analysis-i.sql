# Write your MySQL query statement below
-- WITH CTE AS (
--     SELECT 
--         player_id,
--         device_id,
--         event_date,
--         games_played,
--         ROW_NUMBER() OVER (
--             PARTITION BY player_id
--             ORDER BY event_date
--         ) AS row_num
--     FROM Activity
-- )

-- SELECT
--     player_id,
--     event_date AS first_login
-- FROM CTE
-- WHERE row_num = 1;

# GROUP BY FUNCTION
SELECT 
    player_id,
    MIN(event_date) AS first_login
FROM Activity
GROUP BY player_id;