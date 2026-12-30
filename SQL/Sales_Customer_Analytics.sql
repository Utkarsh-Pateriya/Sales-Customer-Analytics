-- 01. Create the sales table
CREATE TABLE IF NOT EXISTS public.sales_cleaned (
    invoiceno VARCHAR(20),
    stockcode VARCHAR(20),
    description TEXT,
    quantity INTEGER,
    invoicedate TIMESTAMP,
    unitprice NUMERIC(18, 4),
    customerid NUMERIC(12, 1),
    country VARCHAR(100),
    iscancelled BOOLEAN,
    revenue NUMERIC(18, 4)
);


-- 02. Validate the imported sales data
SELECT COUNT(*) AS total_records
FROM public.sales_cleaned;

SELECT *
FROM public.sales_cleaned
LIMIT 5;

SELECT
    COUNT(*) FILTER (WHERE customerid IS NULL) AS missing_customers,
    COUNT(*) FILTER (WHERE description IS NULL) AS missing_descriptions,
    COUNT(*) FILTER (WHERE invoicedate IS NULL) AS missing_dates,
    COUNT(*) FILTER (WHERE revenue IS NULL) AS missing_revenue
FROM public.sales_cleaned;

SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoiceno) AS total_orders,
    COUNT(DISTINCT customerid) AS total_customers
FROM public.sales_cleaned;


-- 03. Analyse monthly sales performance
SELECT
    TO_CHAR(DATE_TRUNC('month', invoicedate), 'YYYY-MM') AS year_month,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoiceno) AS total_orders,
    SUM(quantity) AS total_quantity
FROM public.sales_cleaned
GROUP BY DATE_TRUNC('month', invoicedate)
ORDER BY DATE_TRUNC('month', invoicedate);


-- 04. Identify the top 10 products by revenue
SELECT
    description,
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT invoiceno) AS total_orders
FROM public.sales_cleaned
WHERE description IS NOT NULL
  AND UPPER(description) NOT IN (
      'POSTAGE',
      'DOTCOM POSTAGE',
      'MANUAL'
  )
GROUP BY description
ORDER BY SUM(revenue) DESC
LIMIT 10;


-- 05. Analyse country-wise sales performance
SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoiceno) AS total_orders,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT customerid) AS unique_customers
FROM public.sales_cleaned
GROUP BY country
ORDER BY SUM(revenue) DESC;


-- 06. Identify the top 10 customers by revenue
SELECT
    customerid,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoiceno) AS total_orders,
    SUM(quantity) AS total_quantity,
    MIN(invoicedate) AS first_purchase,
    MAX(invoicedate) AS last_purchase
FROM public.sales_cleaned
WHERE customerid IS NOT NULL
GROUP BY customerid
ORDER BY SUM(revenue) DESC
LIMIT 10;


-- 07. Analyse repeat and one-time customers
WITH customer_orders AS (
    SELECT
        customerid,
        COUNT(DISTINCT invoiceno) AS total_orders
    FROM public.sales_cleaned
    WHERE customerid IS NOT NULL
    GROUP BY customerid
)
SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_orders
GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END
ORDER BY total_customers DESC;


-- 08. Analyse customer inactivity and churn risk
WITH customer_activity AS (
    SELECT
        customerid,
        MAX(invoicedate)::date AS last_purchase,
        SUM(revenue) AS total_revenue,
        COUNT(DISTINCT invoiceno) AS total_orders
    FROM public.sales_cleaned
    WHERE customerid IS NOT NULL
    GROUP BY customerid
),
customer_status AS (
    SELECT
        *,
        DATE '2011-12-09' - last_purchase AS days_inactive,
        CASE
            WHEN DATE '2011-12-09' - last_purchase <= 30
                THEN 'Active'
            WHEN DATE '2011-12-09' - last_purchase <= 60
                THEN 'At Risk'
            WHEN DATE '2011-12-09' - last_purchase <= 90
                THEN 'High Risk'
            ELSE 'Inactive'
        END AS status
    FROM customer_activity
)
SELECT
    status,
    COUNT(*) AS total_customers,
    ROUND(AVG(total_revenue), 2) AS average_revenue,
    ROUND(AVG(total_orders), 2) AS average_orders
FROM customer_status
GROUP BY status
ORDER BY
    CASE status
        WHEN 'Active' THEN 1
        WHEN 'At Risk' THEN 2
        WHEN 'High Risk' THEN 3
        WHEN 'Inactive' THEN 4
    END;


-- 09. Calculate customer RFM scores
WITH customer_rfm AS (
    SELECT
        customerid,
        DATE '2011-12-09' - MAX(invoicedate)::date AS recency,
        COUNT(DISTINCT invoiceno) AS frequency,
        SUM(revenue) AS monetary
    FROM public.sales_cleaned
    WHERE customerid IS NOT NULL
    GROUP BY customerid
),
rfm_scores AS (
    SELECT
        *,
        6 - NTILE(5) OVER (ORDER BY recency ASC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM customer_rfm
)
SELECT
    customerid,
    recency,
    frequency,
    ROUND(monetary, 2) AS monetary,
    r_score,
    f_score,
    m_score,
    CONCAT(r_score, f_score, m_score) AS rfm_score
FROM rfm_scores
ORDER BY monetary DESC
LIMIT 20;


-- 10. Analyse customers by RFM segment
WITH customer_rfm AS (
    SELECT
        customerid,
        DATE '2011-12-09' - MAX(invoicedate)::date AS recency,
        COUNT(DISTINCT invoiceno) AS frequency,
        SUM(revenue) AS monetary
    FROM public.sales_cleaned
    WHERE customerid IS NOT NULL
    GROUP BY customerid
),
rfm_scores AS (
    SELECT
        *,
        6 - NTILE(5) OVER (ORDER BY recency ASC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM customer_rfm
),
customer_segments AS (
    SELECT
        *,
        CASE
            WHEN r_score >= 4 AND f_score >= 4
                THEN 'Champions'
            WHEN r_score >= 3 AND f_score >= 3
                THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score <= 2
                THEN 'Recent Customers'
            WHEN r_score <= 2 AND f_score >= 4
                THEN 'Can''t Lose Them'
            WHEN r_score <= 2 AND f_score >= 2
                THEN 'At Risk'
            WHEN r_score <= 2 AND f_score <= 1
                THEN 'Hibernating'
            ELSE 'Needs Attention'
        END AS customer_segment
    FROM rfm_scores
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(AVG(monetary), 2) AS average_revenue,
    ROUND(AVG(frequency), 2) AS average_orders
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_revenue DESC;


-- 11. Create the consolidated customer analytics table
CREATE TABLE IF NOT EXISTS public.customer_analytics AS
WITH customer_rfm AS (
    SELECT
        customerid,
        DATE '2011-12-09' - MAX(invoicedate)::date AS recency,
        COUNT(DISTINCT invoiceno) AS frequency,
        SUM(revenue) AS monetary,
        MIN(invoicedate) AS first_purchase,
        MAX(invoicedate) AS last_purchase
    FROM public.sales_cleaned
    WHERE customerid IS NOT NULL
    GROUP BY customerid
),
rfm_scores AS (
    SELECT
        *,
        6 - NTILE(5) OVER (ORDER BY recency ASC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM customer_rfm
)
SELECT
    *,
    CONCAT(r_score, f_score, m_score) AS rfm_score,
    CASE
        WHEN r_score >= 4 AND f_score >= 4
            THEN 'Champions'
        WHEN r_score >= 3 AND f_score >= 3
            THEN 'Loyal Customers'
        WHEN r_score >= 4 AND f_score <= 2
            THEN 'Recent Customers'
        WHEN r_score <= 2 AND f_score >= 4
            THEN 'Can''t Lose Them'
        WHEN r_score <= 2 AND f_score >= 2
            THEN 'At Risk'
        WHEN r_score <= 2 AND f_score <= 1
            THEN 'Hibernating'
        ELSE 'Needs Attention'
    END AS customer_segment,
    CASE
        WHEN recency <= 30 THEN 'Active'
        WHEN recency <= 60 THEN 'At Risk'
        WHEN recency <= 90 THEN 'High Risk'
        ELSE 'Inactive'
    END AS customer_status
FROM rfm_scores;


-- 12. Verify the customer analytics table
SELECT COUNT(*) AS total_customers
FROM public.customer_analytics;

SELECT *
FROM public.customer_analytics
LIMIT 5;


-- 13. List all project database tables
SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;