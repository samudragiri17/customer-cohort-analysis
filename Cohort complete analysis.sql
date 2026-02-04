CREATE DATABASE IF NOT EXISTS cohorts;
USE cohorts;

DROP TABLE IF EXISTS transaction;

CREATE TABLE transaction (
    invoice_no VARCHAR(20),
    customer_id INT,
    order_date DATE,
    revenue DECIMAL(10,2)
);

SELECT COUNT(*) FROM transactions;

/* First purchase per customer */
CREATE TABLE first_purchase AS
SELECT customer_id, MIN(order_date) AS first_order_date
FROM transactions
GROUP BY customer_id;

/* Base cohort table */
CREATE TABLE cohort_base AS
SELECT
    t.customer_id,
    t.order_date,
    t.revenue,
    DATE_FORMAT(fp.first_order_date, '%Y-%m-01') AS cohort_month,
    DATE_FORMAT(t.order_date, '%Y-%m-01') AS order_month
FROM transactions t
JOIN first_purchase fp ON t.customer_id = fp.customer_id;

/* Cohort index */
CREATE TABLE cohort_index AS
SELECT *,
TIMESTAMPDIFF(MONTH, cohort_month, order_month) + 1 AS cohort_index
FROM cohort_base;

/* Active users per cohort */
CREATE TABLE cohort_counts AS
SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT customer_id) AS active_users,
    SUM(revenue) AS total_revenue
FROM cohort_index
GROUP BY cohort_month, cohort_index;

/* Cohort size */
CREATE TABLE cohort_size AS
SELECT
    cohort_month,
    COUNT(DISTINCT customer_id) AS cohort_size
FROM cohort_index
WHERE cohort_index = 1
GROUP BY cohort_month;

/* Retention table */
CREATE TABLE retention_table AS
SELECT
    c.cohort_month,
    c.cohort_index,
    c.active_users,
    s.cohort_size,
    ROUND((c.active_users / s.cohort_size) * 100, 2) AS retention_pct,
    c.total_revenue
FROM cohort_counts c
JOIN cohort_size s ON c.cohort_month = s.cohort_month;

/* Avg retention */
SELECT AVG(retention_pct) FROM retention_table WHERE cohort_index > 1;

/* Best revenue cohort */
SELECT cohort_month, SUM(total_revenue) AS revenue
FROM retention_table
GROUP BY cohort_month
ORDER BY revenue DESC;

/* Retention trend */
SELECT cohort_index, AVG(retention_pct)
FROM retention_table
GROUP BY cohort_index;

SELECT * FROM retention_table LIMIT 20;

SELECT * FROM retention_table;


