-- EC_IT143_W4.2_hello_world_s3_ti.sql

-- Q: What is the current date and time?

-- A: Let's ask SQL Server and find out...

SELECT 'Hello World' AS my_message
     , GETDATE() AS current_date_time;