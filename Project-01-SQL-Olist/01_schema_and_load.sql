-- =====================================================================
-- PROJECT: SQL Business Analysis on Olist E-commerce Data
-- FILE 1:  Schema, data load and indexes (MySQL 8.0 / MySQL Workbench)
-- =====================================================================
-- Before running:
--   1. SET GLOBAL local_infile = 1;  (run as root)
--   2. In Workbench: Edit Connection > Advanced > Others > add OPT_LOCAL_INFILE=1
--   3. Disconnect and reconnect, then run this file statement by statement
--      (select all + Ctrl+Shift+Enter runs everything)
-- Change the folder path in the LOAD DATA statements if your CSVs are elsewhere.
-- =====================================================================

-- ---------- 1. Database ----------
DROP DATABASE IF EXISTS olist;
CREATE DATABASE olist CHARACTER SET utf8mb4;
USE olist;

-- ---------- 2. Tables ----------
CREATE TABLE customers (
  customer_id              VARCHAR(32) PRIMARY KEY,
  customer_unique_id       VARCHAR(32),
  customer_zip_code_prefix VARCHAR(10),
  customer_city            VARCHAR(100),
  customer_state           VARCHAR(5)
);

CREATE TABLE sellers (
  seller_id              VARCHAR(32) PRIMARY KEY,
  seller_zip_code_prefix VARCHAR(10),
  seller_city            VARCHAR(100),
  seller_state           VARCHAR(5)
);

CREATE TABLE products (
  product_id                 VARCHAR(32) PRIMARY KEY,
  product_category_name      VARCHAR(100),
  product_name_lenght        INT,
  product_description_lenght INT,
  product_photos_qty         INT,
  product_weight_g           INT,
  product_length_cm          INT,
  product_height_cm          INT,
  product_width_cm           INT
);

CREATE TABLE category_translation (
  product_category_name         VARCHAR(100),
  product_category_name_english VARCHAR(100)
);

CREATE TABLE orders (
  order_id                      VARCHAR(32) PRIMARY KEY,
  customer_id                   VARCHAR(32),
  order_status                  VARCHAR(20),
  order_purchase_timestamp      DATETIME,
  order_approved_at             DATETIME,
  order_delivered_carrier_date  DATETIME,
  order_delivered_customer_date DATETIME,
  order_estimated_delivery_date DATETIME
);

CREATE TABLE order_items (
  order_id            VARCHAR(32),
  order_item_id       INT,
  product_id          VARCHAR(32),
  seller_id           VARCHAR(32),
  shipping_limit_date DATETIME,
  price               DECIMAL(10,2),
  freight_value       DECIMAL(10,2),
  PRIMARY KEY (order_id, order_item_id)
);

CREATE TABLE order_payments (
  order_id             VARCHAR(32),
  payment_sequential   INT,
  payment_type         VARCHAR(30),
  payment_installments INT,
  payment_value        DECIMAL(10,2),
  PRIMARY KEY (order_id, payment_sequential)
);

-- No primary key: review_id is not unique in this dataset
CREATE TABLE order_reviews (
  review_id               VARCHAR(32),
  order_id                VARCHAR(32),
  review_score            INT,
  review_comment_title    VARCHAR(255),
  review_comment_message  TEXT,
  review_creation_date    DATETIME,
  review_answer_timestamp DATETIME
);

-- ---------- 3. Load the CSV files (run each statement once only) ----------
LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/olist_customers_dataset.csv'
INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, @state)
SET customer_state = TRIM(TRAILING '\r' FROM @state);

LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/olist_sellers_dataset.csv'
INTO TABLE sellers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(seller_id, seller_zip_code_prefix, seller_city, @state)
SET seller_state = TRIM(TRAILING '\r' FROM @state);

LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/olist_products_dataset.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_id, product_category_name, @nl, @dl, @pq, @w, @l, @h, @wd)
SET product_name_lenght        = NULLIF(@nl, ''),
    product_description_lenght = NULLIF(@dl, ''),
    product_photos_qty         = NULLIF(@pq, ''),
    product_weight_g           = NULLIF(@w, ''),
    product_length_cm          = NULLIF(@l, ''),
    product_height_cm          = NULLIF(@h, ''),
    product_width_cm           = NULLIF(TRIM(TRAILING '\r' FROM @wd), '');

LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/product_category_name_translation.csv'
INTO TABLE category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_category_name, @eng)
SET product_category_name_english = TRIM(TRAILING '\r' FROM @eng);

LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/olist_orders_dataset.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, customer_id, order_status, @purchase, @approved, @carrier, @delivered, @estimated)
SET order_purchase_timestamp      = NULLIF(@purchase, ''),
    order_approved_at             = NULLIF(@approved, ''),
    order_delivered_carrier_date  = NULLIF(@carrier, ''),
    order_delivered_customer_date = NULLIF(@delivered, ''),
    order_estimated_delivery_date = NULLIF(TRIM(TRAILING '\r' FROM @estimated), '');

LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/olist_order_items_dataset.csv'
INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, @freight)
SET freight_value = TRIM(TRAILING '\r' FROM @freight);

LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/olist_order_payments_dataset.csv'
INTO TABLE order_payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, payment_sequential, payment_type, payment_installments, @value)
SET payment_value = TRIM(TRAILING '\r' FROM @value);

-- order_reviews has no primary key, so loading twice duplicates rows.
-- TRUNCATE first if you are not sure whether it was already loaded.
-- Expect 99,223 rows and 3 warnings (all from one malformed row, row 77917).
TRUNCATE TABLE order_reviews;
LOAD DATA LOCAL INFILE 'C:/Users/katta/OneDrive/Documents/Data Analysis/Resume Projects/olist/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(review_id, order_id, review_score, review_comment_title, review_comment_message,
 review_creation_date, @answered)
SET review_answer_timestamp = NULLIF(TRIM(TRAILING '\r' FROM @answered), '');

-- ---------- 4. Row count check ----------
-- Expected: customers 99441, sellers 3095, products 32951, category_translation 71,
--           orders 99441, order_items 112650, order_payments 103886, order_reviews 99223
SELECT 'customers' AS tbl, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews;

-- ---------- 5. Indexes (created after loading, which is faster) ----------
CREATE INDEX idx_orders_customer  ON orders(customer_id);
CREATE INDEX idx_orders_status    ON orders(order_status);
CREATE INDEX idx_items_product    ON order_items(product_id);
CREATE INDEX idx_items_seller     ON order_items(seller_id);
CREATE INDEX idx_reviews_order    ON order_reviews(order_id);
CREATE INDEX idx_customers_unique ON customers(customer_unique_id);
