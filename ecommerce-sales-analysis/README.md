# E-Commerce Sales Analysis

**Tool:** MySQL &nbsp;|&nbsp; **Domain:** Retail / E-Commerce &nbsp;|&nbsp; **Queries:** 16

An end-to-end SQL project analysing sales data for an e-commerce platform — covering revenue trends, customer behaviour, product performance, and segmentation.

---

## Schema

```
customers
    └── orders
            └── order_items
                    └── products
                            └── categories
```

### Tables
| Table | Description |
|---|---|
| `customers` | Customer details — name, city, state, signup date |
| `orders` | Order header — date, status (Completed / Cancelled / Returned) |
| `order_items` | Line items — product, quantity, unit price |
| `products` | Product catalogue — name, price, stock |
| `categories` | Product categories — Electronics, Clothing, Books, etc. |

---

## Business Questions Answered

1. What is the total revenue from completed orders?
2. What is the monthly revenue trend across 2023?
3. Which are the top 5 products by revenue?
4. Which category contributes the most revenue (with % share)?
5. Who are the top 5 customers by lifetime value (CLV)?
6. Which customers are repeat buyers?
7. What is the average order value (AOV) per month?
8. What is the month-over-month revenue growth rate?
9. How do products rank within their category by revenue?
10. What is the order cancellation and return rate?
11. What does the cumulative revenue curve look like over time?
12. Which customers signed up but never completed an order?
13. Which cities generate the most revenue?
14. Which products are low on stock?
15. How do customers segment by spend (High / Mid / Low value)?
16. Which product pairs are most frequently bought together?

---

## Key SQL Techniques Used

| Technique | Used In |
|---|---|
| INNER JOIN, LEFT JOIN | Revenue by category, customers with no orders |
| GROUP BY + HAVING | Repeat customers, category totals |
| CTEs | MoM growth, customer segmentation |
| LAG() | Month-over-month revenue change |
| RANK() | Product ranking within category |
| NTILE() | Customer spend tier segmentation |
| SUM() OVER() | Cumulative revenue over time |
| DATE_FORMAT() | Monthly grouping |
| Self JOIN | Product pairs bought together |
| CASE WHEN | Spend tier labels |

---

## Sample Queries & Insights

**Month-over-month revenue growth using LAG():**
```sql
WITH monthly_rev AS (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
           ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'Completed'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT month, revenue,
       LAG(revenue) OVER (ORDER BY month) AS prev_month_revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month) * 100, 2) AS mom_growth_pct
FROM monthly_rev;
```

**Customer segmentation using NTILE():**
```sql
SELECT customer_name, total_spend,
       CASE NTILE(3) OVER (ORDER BY total_spend DESC)
           WHEN 1 THEN 'High Value'
           WHEN 2 THEN 'Mid Value'
           WHEN 3 THEN 'Low Value'
       END AS segment
FROM customer_spend;
```

---

## How to Run

1. Open MySQL Workbench
2. Open `ecommerce_sales_analysis.sql`
3. Run the full file — it creates the database, tables, inserts data, and runs all 16 queries
