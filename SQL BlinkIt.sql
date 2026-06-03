Drop table if exists blinkit

CREATE TABLE blinkit (
    sku_id INT PRIMARY KEY,
    category VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    mrp DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL,
    discount_percent DECIMAL(5,2) NOT NULL,
    stock_qty INT NOT NULL
);
select * from blinkit

- 1. Total Products
SELECT COUNT(*) AS total_products
FROM blinkit;

-- 2. View Distinct Categories
SELECT DISTINCT category
FROM blinkit;

-- 3. Total Products in Each Category
SELECT category,
COUNT(*) AS total_products
FROM blinkit
GROUP BY category
ORDER BY total_products DESC;

-- 4. Average MRP by Category
SELECT category,
ROUND(AVG(mrp),2) AS avg_mrp
FROM blinkit
GROUP BY category;

-- 5. Average Discount by Category
SELECT category,
ROUND(AVG(discount_percent),2) AS avg_discount
FROM blinkit
GROUP BY category
ORDER BY avg_discount DESC;

-- 6. Top 10 Most Discounted Products
SELECT *
FROM blinkit
ORDER BY discount_percent DESC
LIMIT 10;

-- 7. Top 10 Highest MRP Products
SELECT product_name,
category,
mrp
FROM blinkit
ORDER BY mrp DESC
LIMIT 10;

-- 8. Cheapest Products
SELECT product_name,
category,
selling_price
FROM blinkit
ORDER BY selling_price
LIMIT 10;

-- 9. Out of Stock Products
SELECT *
FROM blinkit
WHERE stock_qty = 0;

-- 10. Low Stock Products
SELECT *
FROM blinkit
WHERE stock_qty < 20;

-- 11. Total Inventory Value
SELECT ROUND(SUM(stock_qty * selling_price),2) AS inventory_value
FROM blinkit;

-- 12. Inventory Value by Category
SELECT category,
ROUND(SUM(stock_qty * selling_price),2) AS inventory_value
FROM blinkit
GROUP BY category
ORDER BY inventory_value DESC;

-- 13. Brand-wise Product Count
SELECT brand,
COUNT(*) AS total_products
FROM blinkit
GROUP BY brand
ORDER BY total_products DESC;

-- 14. Average Selling Price by Brand
SELECT brand,
ROUND(AVG(selling_price),2) AS avg_price
FROM blinkit
GROUP BY brand
ORDER BY avg_price DESC;

-- 15. Products Above Category Average Price
SELECT *
FROM blinkit b
WHERE selling_price >
(
SELECT AVG(selling_price)
FROM blinkit
WHERE category = b.category
);

-- 16. Maximum Stock Available by Category
SELECT category,
MAX(stock_qty) AS max_stock
FROM blinkit
GROUP BY category;

-- 17. Products Having More Than 40% Discount
SELECT *
FROM blinkit
WHERE discount_percent > 40;

-- 18. Revenue Potential by Category
SELECT category,
ROUND(SUM(stock_qty * selling_price),2) AS revenue_potential
FROM blinkit
GROUP BY category
ORDER BY revenue_potential DESC;

-- 19. Top 5 Categories by Inventory Value
SELECT category,
ROUND(SUM(stock_qty * selling_price),2) AS inventory_value
FROM blinkit
GROUP BY category
ORDER BY inventory_value DESC
LIMIT 5;

-- 20. Brand Contribution Percentage
SELECT
    brand,
    COUNT(*) AS product_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS contribution_percentage
FROM blinkit
GROUP BY brand
ORDER BY contribution_percentage DESC;

-- 21. Rank Products by Selling Price
SELECT product_name,
selling_price,
RANK() OVER(ORDER BY selling_price DESC) AS price_rank
FROM blinkit;

-- 22. Dense Rank Products Within Category
SELECT category,
product_name,
selling_price,
DENSE_RANK() OVER(
PARTITION BY category
ORDER BY selling_price DESC
) AS category_rank
FROM blinkit;

-- 23. Running Total Inventory Value
SELECT sku_id,
SUM(stock_qty * selling_price)
OVER(ORDER BY sku_id) AS running_inventory_value
FROM blinkit;

-- 24. Category Share of Total Products
SELECT
    category,
    COUNT(*) AS product_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS category_share
FROM blinkit
GROUP BY category
ORDER BY category_share DESC;

-- 25. Price Quartile Analysis
SELECT *,
NTILE(4) OVER(ORDER BY selling_price) AS price_quartile
FROM blinkit;

-- 26. Most Expensive Product in Each Category
SELECT *
FROM
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY category
ORDER BY mrp DESC
) AS rn
FROM blinkit
) x
WHERE rn = 1;

-- 27. Stock Distribution Analysis
SELECT category,
AVG(stock_qty) AS avg_stock,
MIN(stock_qty) AS min_stock,
MAX(stock_qty) AS max_stock
FROM blinkit
GROUP BY category;

-- 28. Discount Bucket Analysis
SELECT
CASE
WHEN discount_percent < 10 THEN 'Low Discount'
WHEN discount_percent < 30 THEN 'Medium Discount'
ELSE 'High Discount'
END AS discount_bucket,
COUNT(*) AS product_count
FROM blinkit
GROUP BY discount_bucket;

-- 29. Top 10 Products by Inventory Value
SELECT product_name,
category,
stock_qty,
selling_price,
(stock_qty * selling_price) AS inventory_value
FROM blinkit
ORDER BY inventory_value DESC
LIMIT 10;

-- 30. Category with Highest Average Inventory Value
SELECT category,
ROUND(AVG(stock_qty * selling_price),2) AS avg_inventory_value
FROM blinkit
GROUP BY category
ORDER BY avg_inventory_value DESC;

