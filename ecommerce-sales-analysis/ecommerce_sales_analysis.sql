-- ============================================================
--  PROJECT 1: E-COMMERCE SALES ANALYSIS
--  Tool: MySQL | Author: Tanmay | For: Data Analyst Portfolio
-- ============================================================

-- ─────────────────────────────────────────
--  SECTION 1: DATABASE & TABLE SETUP
-- ─────────────────────────────────────────

CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- Customers table
CREATE TABLE customers (
    customer_id   INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    city          VARCHAR(50),
    state         VARCHAR(50),
    signup_date   DATE
);

-- Categories table
CREATE TABLE categories (
    category_id   INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL
);

-- Products table
CREATE TABLE products (
    product_id    INT PRIMARY KEY AUTO_INCREMENT,
    product_name  VARCHAR(150) NOT NULL,
    category_id   INT,
    price         DECIMAL(10, 2) NOT NULL,
    stock_qty     INT DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Orders table
CREATE TABLE orders (
    order_id      INT PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT,
    order_date    DATE NOT NULL,
    status        ENUM('Completed', 'Cancelled', 'Returned') DEFAULT 'Completed',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Items table (junction between orders and products)
CREATE TABLE order_items (
    item_id       INT PRIMARY KEY AUTO_INCREMENT,
    order_id      INT,
    product_id    INT,
    quantity      INT NOT NULL,
    unit_price    DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- ─────────────────────────────────────────
--  SECTION 2: SAMPLE DATA
-- ─────────────────────────────────────────

INSERT INTO categories (category_name) VALUES
('Electronics'), ('Clothing'), ('Books'), ('Home & Kitchen'), ('Sports');

INSERT INTO customers (customer_name, email, city, state, signup_date) VALUES
('Arjun Sharma',    'arjun.sharma@gmail.com',   'Delhi',     'Delhi',        '2022-01-15'),
('Priya Mehta',     'priya.mehta@yahoo.com',    'Mumbai',    'Maharashtra',  '2022-03-22'),
('Rohit Verma',     'rohit.v@outlook.com',      'Bangalore', 'Karnataka',    '2022-05-10'),
('Sneha Gupta',     'sneha.g@gmail.com',        'Noida',     'Uttar Pradesh','2022-07-04'),
('Karan Singh',     'karan.s@gmail.com',        'Pune',      'Maharashtra',  '2022-08-19'),
('Anjali Nair',     'anjali.n@gmail.com',       'Chennai',   'Tamil Nadu',   '2022-09-01'),
('Vikram Patel',    'vikram.p@hotmail.com',     'Ahmedabad', 'Gujarat',      '2022-10-30'),
('Meera Iyer',      'meera.i@gmail.com',        'Hyderabad', 'Telangana',    '2023-01-11'),
('Suresh Das',      'suresh.d@gmail.com',       'Kolkata',   'West Bengal',  '2023-02-20'),
('Divya Reddy',     'divya.r@gmail.com',        'Noida',     'Uttar Pradesh','2023-04-05'),
('Aditya Kumar',    'aditya.k@gmail.com',       'Delhi',     'Delhi',        '2023-05-18'),
('Pooja Shah',      'pooja.s@gmail.com',        'Mumbai',    'Maharashtra',  '2023-06-25');

INSERT INTO products (product_name, category_id, price, stock_qty) VALUES
('Samsung Galaxy S23',         1, 54999.00,  30),
('Sony WH-1000XM5 Headphones', 1, 24999.00,  50),
('Lenovo IdeaPad Laptop',      1, 45999.00,  20),
('Levi\'s 511 Slim Jeans',     2,  2499.00, 200),
('Nike Air Max Sneakers',      2,  5999.00, 150),
('Zara Summer Dress',          2,  3499.00, 100),
('Atomic Habits (Book)',        3,   499.00, 500),
('Rich Dad Poor Dad',           3,   399.00, 400),
('Clean Code (Programming)',    3,   799.00, 300),
('Prestige Pressure Cooker',   4,  2199.00,  80),
('Philips Air Fryer',          4,  6499.00,  60),
('Bosch Hand Blender',         4,  3299.00,  70),
('Yonex Badminton Racket',     5,  1799.00, 120),
('Nivia Football',             5,   999.00, 200),
('Decathlon Yoga Mat',         5,   699.00, 250);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1,  '2023-01-05', 'Completed'),
(2,  '2023-01-12', 'Completed'),
(3,  '2023-01-20', 'Completed'),
(1,  '2023-02-03', 'Completed'),
(4,  '2023-02-14', 'Cancelled'),
(5,  '2023-02-28', 'Completed'),
(6,  '2023-03-07', 'Completed'),
(7,  '2023-03-15', 'Returned'),
(2,  '2023-03-22', 'Completed'),
(8,  '2023-04-01', 'Completed'),
(9,  '2023-04-10', 'Completed'),
(10, '2023-04-18', 'Completed'),
(3,  '2023-05-02', 'Completed'),
(11, '2023-05-14', 'Completed'),
(12, '2023-05-25', 'Completed'),
(1,  '2023-06-08', 'Completed'),
(4,  '2023-06-17', 'Completed'),
(5,  '2023-07-01', 'Completed'),
(6,  '2023-07-19', 'Cancelled'),
(2,  '2023-08-05', 'Completed'),
(7,  '2023-08-22', 'Completed'),
(8,  '2023-09-03', 'Completed'),
(9,  '2023-09-17', 'Completed'),
(10, '2023-10-01', 'Completed'),
(11, '2023-10-20', 'Completed'),
(12, '2023-11-04', 'Completed'),
(1,  '2023-11-18', 'Completed'),
(3,  '2023-12-02', 'Completed'),
(5,  '2023-12-15', 'Returned'),
(6,  '2023-12-28', 'Completed');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  1, 54999.00),
(1,  7,  2,   499.00),
(2,  4,  2,  2499.00),
(2,  5,  1,  5999.00),
(3,  2,  1, 24999.00),
(3,  9,  1,   799.00),
(4,  11, 1,  6499.00),
(5,  6,  3,  3499.00),
(6,  3,  1, 45999.00),
(7,  13, 2,  1799.00),
(8,  1,  1, 54999.00),
(9,  8,  3,   399.00),
(9,  10, 1,  2199.00),
(10, 12, 1,  3299.00),
(10, 15, 2,   699.00),
(11, 5,  1,  5999.00),
(12, 7,  5,   499.00),
(12, 8,  5,   399.00),
(13, 2,  1, 24999.00),
(14, 4,  3,  2499.00),
(15, 6,  2,  3499.00),
(16, 11, 1,  6499.00),
(17, 14, 3,   999.00),
(18, 3,  1, 45999.00),
(19, 13, 1,  1799.00),
(20, 1,  1, 54999.00),
(20, 2,  1, 24999.00),
(21, 9,  2,   799.00),
(22, 10, 1,  2199.00),
(23, 5,  2,  5999.00),
(24, 7,  4,   499.00),
(25, 12, 1,  3299.00),
(26, 4,  1,  2499.00),
(27, 1,  1, 54999.00),
(27, 11, 1,  6499.00),
(28, 15, 3,   699.00),
(29, 6,  2,  3499.00),
(30, 3,  1, 45999.00);


-- ─────────────────────────────────────────
--  SECTION 3: ANALYSIS QUERIES
-- ─────────────────────────────────────────

-- ── Q1: Total revenue from completed orders only ──────────────────────────
SELECT
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed';


-- ── Q2: Monthly revenue trend (2023) ──────────────────────────────────────
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')           AS month,
    COUNT(DISTINCT o.order_id)                   AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;


-- ── Q3: Top 5 best-selling products by revenue ────────────────────────────
SELECT
    p.product_name,
    c.category_name,
    SUM(oi.quantity)                            AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)  AS total_revenue
FROM order_items oi
JOIN products p  ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o    ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_revenue DESC
LIMIT 5;


-- ── Q4: Revenue by category ───────────────────────────────────────────────
SELECT
    c.category_name,
    COUNT(DISTINCT oi.order_id)                  AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0
        / SUM(SUM(oi.quantity * oi.unit_price)) OVER (), 2
    ) AS revenue_pct
FROM order_items oi
JOIN products p   ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o     ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;


-- ── Q5: Customer Lifetime Value (CLV) — top 5 customers ──────────────────
SELECT
    cu.customer_name,
    cu.city,
    COUNT(DISTINCT o.order_id)                   AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS lifetime_value
FROM customers cu
JOIN orders o     ON cu.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY cu.customer_id, cu.customer_name, cu.city
ORDER BY lifetime_value DESC
LIMIT 5;


-- ── Q6: Repeat customers (ordered more than once) ─────────────────────────
SELECT
    cu.customer_name,
    COUNT(DISTINCT o.order_id) AS order_count
FROM customers cu
JOIN orders o ON cu.customer_id = o.customer_id
WHERE o.status = 'Completed'
GROUP BY cu.customer_id, cu.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY order_count DESC;


-- ── Q7: Average order value (AOV) per month ───────────────────────────────
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')          AS month,
    ROUND(
        SUM(oi.quantity * oi.unit_price)
        / COUNT(DISTINCT o.order_id), 2
    )                                            AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;


-- ── Q8: Month-over-month revenue growth using LAG() ───────────────────────
WITH monthly_rev AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m')         AS month,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'Completed'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month)             AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month) * 100, 2
    )                                               AS mom_growth_pct
FROM monthly_rev;


-- ── Q9: Rank products by revenue within each category ─────────────────────
SELECT
    c.category_name,
    p.product_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS product_revenue,
    RANK() OVER (
        PARTITION BY c.category_id
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    )                                             AS rank_in_category
FROM order_items oi
JOIN products p   ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o     ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY c.category_id, c.category_name, p.product_id, p.product_name
ORDER BY c.category_name, rank_in_category;


-- ── Q10: Order cancellation & return rate ─────────────────────────────────
SELECT
    status,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM orders
GROUP BY status;


-- ── Q11: Running cumulative revenue over time ─────────────────────────────
WITH daily AS (
    SELECT
        o.order_date,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS daily_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'Completed'
    GROUP BY o.order_date
)
SELECT
    order_date,
    daily_revenue,
    ROUND(SUM(daily_revenue) OVER (ORDER BY order_date), 2) AS cumulative_revenue
FROM daily
ORDER BY order_date;


-- ── Q12: Customers who never placed a completed order (LEFT JOIN) ──────────
SELECT
    cu.customer_name,
    cu.email,
    cu.signup_date
FROM customers cu
LEFT JOIN orders o
    ON cu.customer_id = o.customer_id
    AND o.status = 'Completed'
WHERE o.order_id IS NULL;


-- ── Q13: Top city by revenue ──────────────────────────────────────────────
SELECT
    cu.city,
    cu.state,
    COUNT(DISTINCT o.order_id)                  AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)  AS city_revenue
FROM customers cu
JOIN orders o      ON cu.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY cu.city, cu.state
ORDER BY city_revenue DESC;


-- ── Q14: Products with low stock (potential reorder alert) ────────────────
SELECT
    p.product_name,
    c.category_name,
    p.stock_qty
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.stock_qty < 50
ORDER BY p.stock_qty ASC;


-- ── Q15: Customer segmentation by spend using NTILE ───────────────────────
WITH customer_spend AS (
    SELECT
        cu.customer_id,
        cu.customer_name,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spend
    FROM customers cu
    JOIN orders o      ON cu.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'Completed'
    GROUP BY cu.customer_id, cu.customer_name
)
SELECT
    customer_name,
    total_spend,
    NTILE(3) OVER (ORDER BY total_spend DESC) AS spend_tier,
    CASE NTILE(3) OVER (ORDER BY total_spend DESC)
        WHEN 1 THEN 'High Value'
        WHEN 2 THEN 'Mid Value'
        WHEN 3 THEN 'Low Value'
    END AS segment
FROM customer_spend
ORDER BY total_spend DESC;


-- ── Q16: Most popular product pairs bought together ───────────────────────
-- (products appearing in the same order)
SELECT
    p1.product_name AS product_1,
    p2.product_name AS product_2,
    COUNT(*)        AS times_bought_together
FROM order_items oi1
JOIN order_items oi2 ON oi1.order_id = oi2.order_id
                     AND oi1.product_id < oi2.product_id
JOIN products p1 ON oi1.product_id = p1.product_id
JOIN products p2 ON oi2.product_id = p2.product_id
GROUP BY p1.product_id, p1.product_name, p2.product_id, p2.product_name
ORDER BY times_bought_together DESC
LIMIT 10;
