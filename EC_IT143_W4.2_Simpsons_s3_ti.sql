-- EC_IT143_W4.2_Simpsons_s3_ti.sql
-- Step 3: Create an ad hoc SQL query

SELECT
    fd.Name AS Family_Member,
    COUNT(pe.Card_Member) AS Transaction_Count
FROM dbo.Family_Data AS fd
LEFT JOIN dbo.Planet_Express AS pe
    ON fd.Name = pe.Card_Member
GROUP BY
    fd.Name
ORDER BY
    fd.Name;
GO