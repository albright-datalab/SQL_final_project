SELECT *
FROM order_items oi; 

SELECT p.product_name, COUNT(*) AS total_sold, p.list_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id 
GROUP BY p.product_name
ORDER BY total_sold DESC;



SELECT s.state, count(DISTINCT s.store_id), COUNT(DISTINCT c.customer_id)
FROM stores s 
FULL OUTER JOIN customers c ON S.state = C.state 
GROUP BY s.state;

SELECT state, COUNT(*)
FROM customers c 
GROUP BY state;

SELECT state, COUNT(*)
FROM stores s  
GROUP BY state;





SELECT COUNT(DISTINCT s.staff_id)
FROM staffs s;

SELECT COUNT(*)
FROM staffs s; 

SELECT COUNT(DISTINCT C.customer_id)
FROM customers c;  
1
SELECT COUNT(DISTINCT s.manager_id)
FROM staffs s; 



SELECT MIN(oi.discount) AS min_discount, MAX(oi.discount) AS max_discount, AVG(oi.discount) as avg_discount, 
ROUND(SUM(oi.discount * oi.list_price ),2) AS total_discounted
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id; 



SELECT s.state, MIN(oi.discount) AS min_discount, MAX(oi.discount) AS max_discount, AVG(oi.discount) as avg_discount, 
ROUND(SUM(oi.discount * oi.list_price ),2) AS total_discounted
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id
JOIN stores s ON o.store_id = s.store_id 
GROUP BY s.state
ORDER BY s.state;



SELECT s.state, ROUND(AVG(oi.list_price* oi.quantity),2) AS pre_discount_avg_sale, 
ROUND(AVG(oi.list_price* oi.discount *oi.quantity),2) AS avg_discount
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id 
JOIN stores s ON o.store_id = s.store_id 
GROUP BY s.state;



SELECT s.state,
	ROUND(AVG(oi.list_price * oi.quantity), 2)
        AS pre_discount_avg_sale,
    ROUND(AVG(oi.list_price * oi.discount * oi.quantity), 2)
        AS avg_discount,
    ROUND(AVG(oi.list_price * (1 - oi.discount) * oi.quantity), 2)
        AS avg_discounted_sale
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN stores s
    ON o.store_id = s.store_id
GROUP BY s.state
ORDER BY s.state;



SELECT s.state,
	COUNT(DISTINCT o.order_id) AS order_count,
	ROUND(AVG(oi.list_price * oi.quantity), 2)
        AS pre_discount_avg_sale,
    ROUND(AVG(oi.list_price * oi.discount * oi.quantity), 2)
        AS avg_discount,
    ROUND(AVG(oi.list_price * (1 - oi.discount) * oi.quantity), 2)
        AS avg_discounted_sale,
    ROUND(SUM(oi.discount * oi.list_price ),2) AS total_discounted
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN stores s
    ON o.store_id = s.store_id
GROUP BY s.state
ORDER BY s.state;




SELECT s.state, oi.order_id, ROUND(sum(oi.list_price * (1 - oi.discount) * oi.quantity),2) AS order_price
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id 
JOIN stores s ON o.store_id = s.store_id 
GROUP BY s.state, oi.order_id;



SELECT s.state,
    oi.order_id,
    ROUND(SUM(oi.list_price * (1 - oi.discount) * oi.quantity),2) AS order_price
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN stores s
    ON o.store_id = s.store_id
GROUP BY
    s.state,
    oi.order_id
ORDER BY
	s.state, order_price DESC;



SELECT MIN(oi.discount) AS min_discount, MAX(oi.discount) AS max_discount, AVG(oi.discount) as avg_discount, 
ROUND(SUM(oi.discount * oi.list_price ),2) AS total_discounted
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id 

SELECT MIN(oi.discount), MAX(oi.discount), SUM(oi.list_price,)
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id 


SELECT COUNT(DISTINCT s.staff_id)
FROM staffs s 

SELECT COUNT(*)
FROM staffs s 



WITH Staff_Orders AS ( 
    SELECT s.staff_id, SUM(oi.list_price) AS total_sold 
    FROM staffs s 
    JOIN orders o ON s.store_id = o.store_id 
    JOIN order_items oi ON o.order_id = oi.order_id 
    GROUP BY s.staff_id )
SELECT s.first_name  || ' ' || s.last_name  AS staff_name,s2.state, so.total_sold 
FROM staffs s 
JOIN stores s2 ON S.store_id = s2.store_id
JOIN orders o ON s.store_id = o.store_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN Staff_Orders so ON s.staff_id = so.staff_id 
GROUP BY s.staff_id;




WITH Staff_Orders AS (
    SELECT s.staff_id,
        ROUND(SUM(oi.list_price * (1 - oi.discount) * oi.quantity),2) AS total_sold
	FROM staffs s
	JOIN orders o ON s.staff_id = o.staff_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY s.staff_id)
SELECT
    s.first_name || ' ' || s.last_name AS staff_name, s2.state, so.total_sold
FROM staffs s
JOIN stores s2 ON s.store_id = s2.store_id
JOIN Staff_Orders so ON s.staff_id = so.staff_id
ORDER BY so.total_sold DESC;



SELECT COUNT(DISTINCT C.customer_id)
FROM customers c;  
1
SELECT COUNT(DISTINCT s.manager_id)
FROM staffs s; 


WITH 

SELECT p.product_name, COUNT(*) AS total_sold, p.list_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id 
GROUP BY p.product_name
ORDER BY total_sold DESC;



SELECT p.product_name, COUNT(*) AS total_sold, p.list_price,
    ROUND(SUM(oi.list_price * (1 - oi.discount) * oi.quantity),2) AS discounted_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id 
WHERE o.order_date LIKE '2018%'
GROUP BY p.product_id, p.product_name, p.list_price
ORDER BY discounted_revenue DESC;


SELECT *
FROM stocks

