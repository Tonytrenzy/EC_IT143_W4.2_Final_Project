-- EC_IT143_W4.2_MyFC_s6_ti.sql
-- Step 6: Load the table from the view using an ad hoc script

TRUNCATE TABLE dbo.t_MyFC_Player_Count;
GO

INSERT INTO dbo.t_MyFC_Player_Count
(
    Team_Code,
    Player_Count
)
SELECT
    v.Team_Code,
    v.Player_Count
FROM dbo.v_MyFC_Player_Count AS v;
GO

-- Verify the loaded data
SELECT *
FROM dbo.t_MyFC_Player_Count
ORDER BY Team_Code;
GO