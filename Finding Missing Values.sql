-- Missing values: In the orders table, which columns have missing (NULL) values, and how many?

-- Method 1

SELECT 
COUNT(*)-COUNT("order_id") AS order_id,
COUNT(*)-COUNT(customer_id) AS customer_id,
COUNT(*)-COUNT(order_status) AS order_status,
COUNT(*)-COUNT(order_purchase_timestamp) AS order_purchase_timestamp,
COUNT(*)-COUNT(order_approved_at) AS order_approved_at,
COUNT(*)-COUNT(order_delivered_carrier_date) AS order_delivered_carrier_date,
COUNT(*)-COUNT(order_delivered_customer_date) AS order_delivered_customer_date,
COUNT(*)-COUNT(order_estimated_delivery_date) AS order_estimated_delivery_date
FROM orders o;

-- Method 2
SELECT 
SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id,
SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_id ,
SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS order_status,
SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS order_purchase_timestamp,
SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS order_approved_at,
SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS order_delivered_carrier_date,
SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS order_delivered_customer_date,
SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS order_estimated_delivery_date
FROM orders o;


-- Method 3

SELECT 
GROUP_CONCAT(
'SELECT  ''' ||name||'''  AS column_name ,
COUNT(*) - COUNT("'||name||'")  AS null_count FROM orders', 
' UNION ALL ' 
) ||';'
FROM pragma_table_info('orders');


SELECT  'order_id'  AS column_name ,
	COUNT(*) - COUNT("order_id")  AS null_count 
	FROM orders UNION ALL 
SELECT  'customer_id'  AS column_name ,
	COUNT(*) - COUNT("customer_id")  AS null_count 
	FROM orders UNION ALL 
SELECT  'order_status'  AS column_name ,
	COUNT(*) - COUNT("order_status")  AS null_count 
	FROM orders UNION ALL 
SELECT  'order_purchase_timestamp'  AS column_name ,
	COUNT(*) - COUNT("order_purchase_timestamp")  AS null_count 
	FROM orders UNION ALL 
SELECT  'order_approved_at'  AS column_name ,
	COUNT(*) - COUNT("order_approved_at")  AS null_count 
	FROM orders UNION ALL 
SELECT  'order_delivered_carrier_date'  AS column_name ,
	COUNT(*) - COUNT("order_delivered_carrier_date")  AS null_count 
	FROM orders UNION ALL 
SELECT  'order_delivered_customer_date'  AS column_name ,
	COUNT(*) - COUNT("order_delivered_customer_date")  AS null_count 
	FROM orders UNION ALL 
SELECT  'order_estimated_delivery_date'  AS column_name ,
	COUNT(*) - COUNT("order_estimated_delivery_date")  AS null_count 
	FROM orders;
