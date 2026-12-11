WITH ranked_logs AS (
    SELECT
        num,
        -- 현재 행의 다음 1번째, 다음 2번째 행의 num 값을 같은 줄로 가져옵니다.
        LEAD(num, 1) OVER (ORDER BY id) AS next_1_num,
        LEAD(num, 2) OVER (ORDER BY id) AS next_2_num
    FROM Logs
)
SELECT DISTINCT num AS ConsecutiveNums
FROM ranked_logs
WHERE num = next_1_num
  AND num = next_2_num;