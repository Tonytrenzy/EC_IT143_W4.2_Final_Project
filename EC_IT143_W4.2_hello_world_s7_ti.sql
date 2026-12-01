-- EC_IT143_W4.2_hello_world_s7_ti.sql

-- Q: What is the current date and time?

-- A: Let's ask SQL Server and find out...

DROP PROCEDURE IF EXISTS dbo.usp_hello_world_load;
GO

CREATE PROCEDURE dbo.usp_hello_world_load
AS

/**************************************************************************************************
NAME:       dbo.usp_hello_world_load

PURPOSE:    Hello World - Load User Stored Procedure

MODIFICATION LOG:
Ver     Date        Author          Description
1.0     12/01/2026  TI              1. Built this script for EC_IT143

RUNTIME:
1s

NOTES:
This script exists to help me learn Step 7 of 8 in the Answer-Focused
Approach for T-SQL Data Manipulation.
**************************************************************************************************/

BEGIN

    -- 1) Reload data

    TRUNCATE TABLE dbo.t_hello_world;

    INSERT INTO dbo.t_hello_world
        SELECT v.my_message
             , v.current_date_time
        FROM dbo.v_hello_world_load AS v;


    -- 2) Review results

    SELECT t.*
    FROM dbo.t_hello_world AS t;

END;
GO