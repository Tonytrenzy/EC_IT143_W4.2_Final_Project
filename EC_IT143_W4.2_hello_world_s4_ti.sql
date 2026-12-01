-- EC_IT143_W4.2_hello_world_s4_ti.sql

-- Q: What is the current date and time?

-- A: Let's ask SQL Server and find out...

-- Create the Hello World - Load View

DROP VIEW IF EXISTS dbo.v_hello_world_load;
GO

CREATE VIEW dbo.v_hello_world_load
AS

/**************************************************************************************************
NAME:       dbo.v_hello_world_load

PURPOSE:    Create the Hello World - Load View

NOTES:      This script exists to help me learn Step 4 of 8 in the
            Answer-Focused Approach for T-SQL Data Manipulation.
**************************************************************************************************/

SELECT 'Hello World' AS my_message
     , GETDATE() AS current_date_time;
GO