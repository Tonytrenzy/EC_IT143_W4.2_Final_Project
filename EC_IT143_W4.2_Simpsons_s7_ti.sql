-- EC_IT143_W4.2_Simpsons_s7_ti.sql
-- Step 7: Turn the ad hoc script into a stored procedure

DROP PROCEDURE IF EXISTS dbo.usp_Simpsons_Transaction_Count_Load;
GO

CREATE PROCEDURE dbo.usp_Simpsons_Transaction_Count_Load
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.t_Simpsons_Transaction_Count;

    INSERT INTO dbo.t_Simpsons_Transaction_Count
    (
        Family_Member,
        Transaction_Count
    )
    SELECT
        v.Family_Member,
        v.Transaction_Count
    FROM dbo.v_Simpsons_Transaction_Count AS v;

    SELECT *
    FROM dbo.t_Simpsons_Transaction_Count
    ORDER BY Family_Member;
END;
GO