-- =====================================================================
-- PROJECT: SQL Business Analysis on Olist E-commerce Data
-- FILE 3:  Business queries Q1-Q6
-- =====================================================================
-- DEFINITIONS
--   Revenue = order_items.price (excludes freight), in Brazilian reais (R$)
--   Only orders with order_status = 'delivered' are counted
-- =====================================================================
USE olist;

-- ---------------------------------------------------------------------
-- Q1: Monthly revenue and month-over-month growth
-- Concepts: CTE, DATE_FORMAT, LAG() window function
-- Restricted to Jan 2017 - Aug 2018 because other months have too few orders.
-- Finding: Peak month was Nov 2017 (R$987,765, Black Friday).
--          Revenue Jan-Aug 2018 was R$7.22M vs R$5.96M for all of 2017.
-- ---------------------------------------------------------------------
WITH monthly AS (
  SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
         SUM(oi.price) AS revenue
  FROM orders o
  JOIN order_items oi ON o.order_id = oi.order_id
  WHERE o.order_status = 'delivered'
    AND o.order_purchase_timestamp >= '2017-01-01'
    AND o.order_purchase_timestamp <  '2018-09-01'
  GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
)
SELECT month,
       ROUND(revenue, 0) AS revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month), 1) AS mom_growth_pct
FROM monthly
ORDER BY month;

-- ---------------------------------------------------------------------
-- Q2: Top 10 product categories by revenue
-- Concepts: multi-table joins, LEFT JOIN, COALESCE, RANK()
-- Finding: health_beauty led with R$1.23M. Top 5 categories (health_beauty,
--          watches_gifts, bed_bath_table, sports_leisure, computers_accessories)
--          made up about 40% of delivered revenue.
-- ---------------------------------------------------------------------
SELECT COALESCE(t.product_category_name_english, p.product_category_name) AS category,
       ROUND(SUM(oi.price), 0) AS revenue,
       RANK() OVER (ORDER BY SUM(oi.price) DESC) AS rnk
FROM order_items oi
JOIN orders o   ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation t ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY COALESCE(t.product_category_name_english, p.product_category_name)
ORDER BY rnk
LIMIT 10;

-- ---------------------------------------------------------------------
-- Q3: Revenue and share by customer state
-- Concepts: aggregation, window function over the full result (SUM() OVER ())
-- Finding: SP drove 38.3% of revenue. SP + RJ + MG together made up 63.3%.
-- ---------------------------------------------------------------------
SELECT c.customer_state,
       ROUND(SUM(oi.price), 0) AS revenue,
       ROUND(100.0 * SUM(oi.price) / SUM(SUM(oi.price)) OVER (), 1) AS pct_of_total
FROM orders o
JOIN customers c    ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY revenue DESC;

-- ---------------------------------------------------------------------
-- Q4: Do late deliveries lower review scores?
-- Concepts: two CTEs, CASE, joins, averaging reviews per order first (DQ3)
-- Finding: On time = 88,162 orders, avg score 4.29.
--          Late    =  7,661 orders, avg score 2.57. A 1.72-point gap.
--          (Association, not proof of cause.)
-- ---------------------------------------------------------------------
WITH delivery AS (
  SELECT order_id,
         CASE WHEN order_delivered_customer_date > order_estimated_delivery_date
              THEN 'Late' ELSE 'On time' END AS delivery_status
  FROM orders
  WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
),
review_avg AS (
  SELECT order_id, AVG(review_score) AS score
  FROM order_reviews
  GROUP BY order_id
)
SELECT d.delivery_status,
       COUNT(*) AS orders,
       ROUND(AVG(r.score), 2) AS avg_review_score
FROM delivery d
JOIN review_avg r ON d.order_id = r.order_id
GROUP BY d.delivery_status;

-- ---------------------------------------------------------------------
-- Q5: Top 3 sellers in each seller state
-- Concepts: ROW_NUMBER() OVER (PARTITION BY ...), CTEs
-- Result: 56 rows (up to 3 sellers per state).
-- ---------------------------------------------------------------------
WITH seller_rev AS (
  SELECT s.seller_state, s.seller_id, SUM(oi.price) AS revenue
  FROM order_items oi
  JOIN sellers s ON oi.seller_id = s.seller_id
  JOIN orders o  ON oi.order_id = o.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY s.seller_state, s.seller_id
),
ranked AS (
  SELECT seller_state, seller_id, revenue,
         ROW_NUMBER() OVER (PARTITION BY seller_state ORDER BY revenue DESC) AS rn
  FROM seller_rev
)
SELECT seller_state, seller_id, ROUND(revenue, 0) AS revenue, rn AS rank_in_state
FROM ranked
WHERE rn <= 3
ORDER BY seller_state, rn;

-- Q5b: Top 5 sellers overall
-- Finding: Top seller earned R$226,988 (SP). 4 of the top 5 sellers are in SP;
--          the other is in BA (R$217,940).
WITH seller_rev AS (
  SELECT s.seller_state, s.seller_id, SUM(oi.price) AS revenue
  FROM order_items oi
  JOIN sellers s ON oi.seller_id = s.seller_id
  JOIN orders o  ON oi.order_id = o.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY s.seller_state, s.seller_id
)
SELECT seller_state, seller_id, ROUND(revenue, 0) AS revenue
FROM seller_rev
ORDER BY revenue DESC
LIMIT 5;

-- ---------------------------------------------------------------------
-- Q6: Repeat vs one-time customers
-- Concepts: subquery in FROM, CASE, percentage with window function
-- Uses customer_unique_id, because customer_id changes with every order.
-- Finding: One-time = 90,557 (97.0%). Repeat = 2,801 (3.0%).
-- ---------------------------------------------------------------------
SELECT CASE WHEN order_count > 1 THEN 'Repeat' ELSE 'One-time' END AS customer_type,
       COUNT(*) AS customers,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM (
  SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS order_count
  FROM orders o
  JOIN customers c ON o.customer_id = c.customer_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
) t
GROUP BY CASE WHEN order_count > 1 THEN 'Repeat' ELSE 'One-time' END;

-- ---------------------------------------------------------------------
-- Headline numbers query (peak month, yearly revenue, total revenue)
-- Results: peak month 2017-11 = R$987,765; 2017 = R$5,962,902;
--          2018 Jan-Aug = R$7,218,125; total delivered = R$13,221,498
-- ---------------------------------------------------------------------
SELECT 'delivered revenue 2017' AS item, ROUND(SUM(oi.price), 0) AS value
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered' AND YEAR(o.order_purchase_timestamp) = 2017
UNION ALL
SELECT 'delivered revenue 2018 (Jan-Aug)', ROUND(SUM(oi.price), 0)
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2018-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
UNION ALL
SELECT 'total delivered revenue', ROUND(SUM(oi.price), 0)
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';
