-- EC_IT143_W4.2_Simpsons_s5_1_ti.sql
-- Step 5.1: Turn the view into a table

DROP TABLE IF EXISTS dbo.t_Simpsons_Transaction_Count;
GO

SELECT
    v.Family_Member,
    v.Transaction_Count
INTO dbo.t_Simpsons_Transaction_Count
FROM dbo.v_Simpsons_Transaction_Count AS v;
GO

-- Verify the new table
SELECT *
FROM dbo.t_Simpsons_Transaction_Count
ORDER BY Family_Member;
GO