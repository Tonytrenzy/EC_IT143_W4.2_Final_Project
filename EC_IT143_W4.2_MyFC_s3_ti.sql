-- EC_IT143_W4.2_MyFC_s3_ti.sql

-- Q: How many players are on each team?

-- A: Count the number of players belonging to each team.

SELECT
       t.t_code AS Team_Code,
       COUNT(DISTINCT p.Anonymous_Player_ID) AS Player_Count

FROM dbo.tblTeamDim_Safe AS t

INNER JOIN dbo.tblPlayerDim_Safe AS p
    ON t.t_id = p.t_id

GROUP BY
         t.t_code

ORDER BY
         t.t_code;