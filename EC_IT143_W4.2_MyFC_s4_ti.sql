-- EC_IT143_W4.2_MyFC_s4_ti.sql

-- Q: How many players are on each team?

-- A: Count the number of players belonging to each team.

DROP VIEW IF EXISTS dbo.v_MyFC_Player_Count;
GO

CREATE VIEW dbo.v_MyFC_Player_Count
AS

/**************************************************************************************************
NAME:       dbo.v_MyFC_Player_Count

PURPOSE:    Display the number of players on each team.

NOTES:      This script exists to help me learn Step 4 of 8 in the
            Answer-Focused Approach for T-SQL Data Manipulation.
**************************************************************************************************/

SELECT
       t.t_code AS Team_Code,
       COUNT(DISTINCT p.Anonymous_Player_ID) AS Player_Count

FROM dbo.tblTeamDim_Safe AS t

INNER JOIN dbo.tblPlayerDim_Safe AS p
    ON t.t_id = p.t_id

GROUP BY
         t.t_code;
GO