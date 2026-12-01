-- EC_IT143_W4.2_Simpsons_s5_2_ti.sql
-- Step 5.2: Refine the table with data types and constraints

ALTER TABLE dbo.t_Simpsons_Transaction_Count
ALTER COLUMN Family_Member NVARCHAR(100) NOT NULL;
GO

ALTER TABLE dbo.t_Simpsons_Transaction_Count
ALTER COLUMN Transaction_Count INT NOT NULL;
GO

ALTER TABLE dbo.t_Simpsons_Transaction_Count
ADD CONSTRAINT PK_t_Simpsons_Transaction_Count
PRIMARY KEY CLUSTERED (Family_Member ASC);
GO

-- Verify the refined table
SELECT *
FROM dbo.t_Simpsons_Transaction_Count
ORDER BY Family_Member;
GO