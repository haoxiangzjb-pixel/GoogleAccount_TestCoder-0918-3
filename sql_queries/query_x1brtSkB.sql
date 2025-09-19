-- SQL查询：连接用户表和订单表
-- 假设用户表为 users，订单表为 orders
-- 连接条件是 users.id = orders.user_id

SELECT u.id AS user_id, u.name AS user_name, o.id AS order_id, o.order_date, o.total_amount
FROM users u
INNER JOIN orders o ON u.id = o.user_id
ORDER BY u.id, o.order_date;