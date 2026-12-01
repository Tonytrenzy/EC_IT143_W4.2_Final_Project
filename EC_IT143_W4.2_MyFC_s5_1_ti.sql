-- EC_IT143_W4.2_MyFC_s5_1_ti.sql
-- Step 5.1: Turn the view into a table

DROP TABLE IF EXISTS dbo.t_MyFC_Player_Count;
GO

SELECT
       v.Team_Code,
       v.Player_Count
INTO dbo.t_MyFC_Player_Count
FROM dbo.v_MyFC_Player_Count AS v;
GO

-- Verify the new table
SELECT *
FROM dbo.t_MyFC_Player_Count
ORDER BY Team_Code;
GO