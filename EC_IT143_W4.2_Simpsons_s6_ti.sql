-- EC_IT143_W4.2_Simpsons_s6_ti.sql
-- Step 6: Load the table from the view using an ad hoc script

TRUNCATE TABLE dbo.t_Simpsons_Transaction_Count;
GO

INSERT INTO dbo.t_Simpsons_Transaction_Count
(
    Family_Member,
    Transaction_Count
)
SELECT
    v.Family_Member,
    v.Transaction_Count
FROM dbo.v_Simpsons_Transaction_Count AS v;
GO

-- Verify the loaded data
SELECT *
FROM dbo.t_Simpsons_Transaction_Count
ORDER BY Family_Member;
GO