-- SQL Query to join Users and Orders tables
-- Assuming the tables are named 'users' and 'orders'
-- and they are linked by a 'user_id' field in the 'orders' table.

SELECT 
    u.id AS user_id,
    u.name AS user_name,
    u.email AS user_email,
    o.id AS order_id,
    o.order_date,
    o.total_amount
FROM 
    users u
INNER JOIN 
    orders o ON u.id = o.user_id;