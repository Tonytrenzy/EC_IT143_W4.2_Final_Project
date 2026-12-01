-- EC_IT143_W4.2_MyFC_s5_2_ti.sql
-- Step 5.2: Refine the table with data types and constraints

ALTER TABLE dbo.t_MyFC_Player_Count
ALTER COLUMN Team_Code VARCHAR(10) NOT NULL;
GO

ALTER TABLE dbo.t_MyFC_Player_Count
ALTER COLUMN Player_Count INT NOT NULL;
GO

ALTER TABLE dbo.t_MyFC_Player_Count
ADD CONSTRAINT PK_t_MyFC_Player_Count
PRIMARY KEY CLUSTERED (Team_Code ASC);
GO

-- Verify the refined table
SELECT *
FROM dbo.t_MyFC_Player_Count
ORDER BY Team_Code;
GO