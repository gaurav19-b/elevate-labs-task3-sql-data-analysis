USE ecommerce_sql_database;
SELECT COUNT(*) AS customers_count FROM customers;
SELECT COUNT(*) AS products_count FROM products;
SELECT COUNT(*) AS orders_count FROM orders;

USE ecommerce_sql_database;

-- =========================================================
-- a. Filtering, Grouping, and Sorting (WHERE, GROUP BY, ORDER BY)
-- =========================================================
SELECT
    payment_method,
    COUNT(order_id) AS delivered_orders,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- =========================================================
-- b. Joins (INNER JOIN, LEFT JOIN, and RIGHT JOIN)
-- =========================================================
-- b1. INNER JOIN: Orders matched with customer and product details
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    c.region,
    p.product_name,
    p.category,
    o.quantity,
    o.total_amount
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id
ORDER BY o.order_id
LIMIT 15;

-- b2. LEFT JOIN: All 25 customers, including those with 0 orders (customers 121-125)
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(o.order_id) AS order_count,
    COALESCE(ROUND(SUM(o.total_amount), 2), 0.00) AS total_spent
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spent DESC, c.customer_id ASC;

-- b3. RIGHT JOIN: All 15 products and any matching order counts
	SELECT
		p.product_id,
		p.product_name,
		p.category,
		COUNT(o.order_id) AS times_ordered,
		COALESCE(ROUND(SUM(o.total_amount), 2), 0.00) AS product_revenue
	FROM orders o
	RIGHT JOIN products p
		ON o.product_id = p.product_id
	GROUP BY p.product_id, p.product_name, p.category
	ORDER BY product_revenue DESC;

-- =========================================================
-- c. Subquery: Customers spending above average customer spend
-- =========================================================


-- =========================================================
-- d. Aggregate Functions (SUM, AVG) & Average Revenue Per User (ARPU)
-- =========================================================
	SELECT
		ROUND(SUM(total_amount), 2) AS total_revenue,
		ROUND(SUM(profit), 2) AS total_profit,
		ROUND(AVG(total_amount), 2) AS avg_order_value,
		COUNT(DISTINCT customer_id) AS active_customers,
		ROUND(SUM(total_amount) / NULLIF(COUNT(DISTINCT customer_id), 0), 2) AS arpu
	FROM orders;

-- =========================================================
-- e. Create a View for Analysis
-- =========================================================
CREATE OR REPLACE VIEW vw_category_region_performance AS
SELECT
    p.category,
    c.region,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_units_sold,
    ROUND(SUM(o.total_amount), 2) AS total_revenue,
    ROUND(SUM(o.profit), 2) AS total_profit,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category, c.region;

-- Query the view to verify its output
SELECT *
FROM vw_category_region_performance
ORDER BY total_revenue DESC;

-- =========================================================
-- f. Optimize Queries with Indexes
-- =========================================================
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_product_id ON orders (product_id);
CREATE INDEX idx_orders_order_date_status ON orders (order_date, order_status);

-- Verify indexes created on orders
SHOW INDEX FROM orders;