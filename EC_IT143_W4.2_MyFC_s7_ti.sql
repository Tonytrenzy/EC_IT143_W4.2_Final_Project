-- EC_IT143_W4.2_MyFC_s7_ti.sql
-- Step 7: Turn the ad hoc script into a stored procedure

DROP PROCEDURE IF EXISTS dbo.usp_MyFC_Player_Count_Load;
GO

CREATE PROCEDURE dbo.usp_MyFC_Player_Count_Load
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.t_MyFC_Player_Count;

    INSERT INTO dbo.t_MyFC_Player_Count
    (
        Team_Code,
        Player_Count
    )
    SELECT
        v.Team_Code,
        v.Player_Count
    FROM dbo.v_MyFC_Player_Count AS v;

    SELECT *
    FROM dbo.t_MyFC_Player_Count
    ORDER BY Team_Code;
END;
GO