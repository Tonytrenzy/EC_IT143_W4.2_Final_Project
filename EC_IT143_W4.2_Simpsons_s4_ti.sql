-- EC_IT143_W4.2_Simpsons_s4_ti.sql
-- Step 4: Turn the query into a view

DROP VIEW IF EXISTS dbo.v_Simpsons_Transaction_Count;
GO

CREATE VIEW dbo.v_Simpsons_Transaction_Count
AS
/**************************************************************************************************
NAME:       dbo.v_Simpsons_Transaction_Count
PURPOSE:    Display the number of purchasing transactions associated with each family member.
NOTES:      This script demonstrates Step 4 of the Answer-Focused Approach for T-SQL Data Manipulation.
**************************************************************************************************/
SELECT
    fd.Name AS Family_Member,
    COUNT(pe.Card_Member) AS Transaction_Count
FROM dbo.Family_Data AS fd
LEFT JOIN dbo.Planet_Express AS pe
    ON fd.Name = pe.Card_Member
GROUP BY
    fd.Name;
GO

-- Test the view
SELECT *
FROM dbo.v_Simpsons_Transaction_Count
ORDER BY Family_Member;
GO