WITH user_stats AS (
    SELECT
        user_id,
        COUNT(*) AS prompt_count,
        AVG(tokens) AS avg_tokens,
        MAX(tokens > (
            SELECT AVG(p2.tokens)
            FROM prompts p2
            WHERE p2.user_id = prompts.user_id
        )) AS has_above_avg
    FROM prompts
    GROUP BY user_id
    HAVING COUNT(*) >= 3
)
SELECT
    user_id,
    prompt_count,
    ROUND(avg_tokens, 2) AS avg_tokens
FROM user_stats
WHERE has_above_avg = 1
ORDER BY avg_tokens DESC, user_id ASC;