

-- ============================================================
--    ASSIGNMENT 03 — GROUP BY, HAVING & SUBQUERIES
--    Database  : BikeStores
--    Topics    : GROUP BY · Aggregate Functions · HAVING
--                Subqueries · JOINs with GROUP BY
-- ============================================================


-- ============================================================
--  SECTION A — GROUP BY & AGGREGATE FUNCTIONS
-- ============================================================

-- Q1. Count total orders by each customer.
SELECT customer_id, COUNT(order_id) AS order_count
FROM sales.orders
GROUP BY customer_id
ORDER BY order_count DESC;


-- Q2. Total orders for each store.
SELECT store_id, COUNT(order_id) AS total_orders
FROM sales.orders
GROUP BY store_id;


-- Q3. Calculate net revenue per order.
SELECT order_id, 
       SUM(quantity * list_price * (1 - discount)) AS net_revenue
FROM sales.order_items
GROUP BY order_id
ORDER BY net_revenue DESC;


-- Q4. Average list price per category (rounded to 2 decimal places).
SELECT category_id, ROUND(AVG(list_price), 2) AS avg_price
FROM production.products
GROUP BY category_id;


-- Q5. Total orders placed in each year.
SELECT YEAR(order_date) AS order_year, COUNT(order_id) AS total_orders
FROM sales.orders
GROUP BY YEAR(order_date)
ORDER BY order_year;


-- ============================================================
--  SECTION B — HAVING CLAUSE
-- ============================================================

-- Q6. Customers with MORE than 5 orders.
SELECT customer_id, COUNT(order_id) AS order_count
FROM sales.orders
GROUP BY customer_id
HAVING COUNT(order_id) > 5;


-- Q7. Categories where AVERAGE list price > $1,500.
SELECT category_id, AVG(list_price) AS avg_price
FROM production.products
GROUP BY category_id
HAVING AVG(list_price) > 1500;


-- Q8. Customers who placed at least 2 orders in 2017.
SELECT customer_id, YEAR(order_date) AS order_year, COUNT(order_id) AS order_count
FROM sales.orders
WHERE YEAR(order_date) = 2017
GROUP BY customer_id, YEAR(order_date)
HAVING COUNT(order_id) >= 2;


-- ============================================================
--  SECTION C — SUBQUERIES
-- ============================================================

-- Q9. Orders by customers in 'Houston' (Using Subquery).
SELECT * 
FROM sales.orders
WHERE customer_id IN (SELECT customer_id FROM sales.customers WHERE city = 'Houston');


-- Q10. Products with price > AVERAGE price of all products.
SELECT product_name, list_price
FROM production.products
WHERE list_price > (SELECT AVG(list_price) FROM production.products);


-- Q11. Products in 'Mountain Bikes' or 'Road Bikes' (Using Subquery).
SELECT product_name, list_price
FROM production.products
WHERE category_id IN (SELECT category_id FROM production.categories 
                      WHERE category_name IN ('Mountain Bikes', 'Road Bikes'));


-- Q12. Customers who have NEVER placed an order.
SELECT customer_id, first_name, last_name
FROM sales.customers
WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM sales.orders);


-- ============================================================
--  SECTION D — JOINs WITH GROUP BY
-- ============================================================

-- Q13. Total orders per city.
SELECT c.city, COUNT(o.order_id) AS total_orders
FROM sales.customers c
JOIN sales.orders o ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_orders DESC;


-- Q14. Orders handled by each staff member.
SELECT CONCAT(s.first_name, ' ', s.last_name) AS staff_name, 
       COUNT(o.order_id) AS order_count
FROM sales.staffs s
JOIN sales.orders o ON s.staff_id = o.staff_id
GROUP BY s.first_name, s.last_name
ORDER BY order_count DESC;


-- Q15. (BONUS) Customers who spent more than $10,000 total.
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name, 
       SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_spent
FROM sales.customers c
JOIN sales.orders o ON c.customer_id = o.customer_id
JOIN sales.order_items oi ON o.order_id = oi.order_id
GROUP BY c.first_name, c.last_name
HAVING SUM(oi.quantity * oi.list_price * (1 - oi.discount)) > 10000
ORDER BY total_spent DESC;


-- ============================================================
--  END OF ASSIGNMENT 03
-- ============================================================