-- =====================================================================
-- PROJECT: SQL Business Analysis on Olist E-commerce Data
-- FILE 2:  Data quality checks (run before any analysis)
-- =====================================================================
USE olist;

-- DQ1: Orders by status. Decides which orders count as revenue.
-- Result: 96,478 of 99,441 orders are 'delivered'. Only delivered orders are analysed.
SELECT order_status, COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

-- DQ2: Delivered orders with no delivery date
-- Result: 8
SELECT COUNT(*) AS delivered_missing_date
FROM orders
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NULL;

-- DQ3: Orders with more than one review (reviews are not 1:1 with orders)
-- Result: 547. This is why Q4 averages review scores per order before joining.
SELECT COUNT(*) AS orders_with_multiple_reviews
FROM (SELECT order_id FROM order_reviews GROUP BY order_id HAVING COUNT(*) > 1) t;

-- DQ4: Products with no category
-- Result: 610. Handled with COALESCE in Q2 so no rows are lost.
SELECT COUNT(*) AS products_without_category
FROM products
WHERE product_category_name IS NULL OR product_category_name = '';

-- DQ5: Reconciliation of item totals vs payment totals
-- Result: payments_total = 16,008,872. Fill in items_total from your own run.
SELECT ROUND((SELECT SUM(price + freight_value) FROM order_items), 0) AS items_total,
       ROUND((SELECT SUM(payment_value) FROM order_payments), 0)       AS payments_total;

-- DQ6: Date range of the data
-- Result: 2016-09-04 to 2018-10-17
SELECT MIN(order_purchase_timestamp) AS first_order,
       MAX(order_purchase_timestamp) AS last_order
FROM orders;

-- DQ7: Months with very thin data (why trend analysis starts Jan 2017 and ends Aug 2018)
-- Sep-Dec 2016 and Sep-Oct 2018 have very few orders, and Nov 2016 has none, so growth
-- percentages there are meaningless (e.g. +1,025,573% for Jan 2017).
SELECT DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month, COUNT(*) AS orders
FROM orders
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY month;

-- Other finding (from the load step): 1 review row (CSV row 77917) had malformed dates
-- because the comment text contained line breaks. 3 warnings, 1 row, about 0.001%.
