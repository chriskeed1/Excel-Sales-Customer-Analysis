
-- =====================================================
-- PROJECT: Excel Sales & Customer Analysis
-- PURPOSE: Extract sales, customer and product data
-- SOURCE: Gold Layer
-- =====================================================

SELECT
    fs.order_number AS [Order Number],
    fs.order_date AS [Order Date],
    dc.customer_id AS [Customer ID],
    dc.first_name AS [First Name],
    dc.last_name AS [Last Name],
    dc.country AS [Country],
    dp.product_id AS [Product ID],
    dp.product_name AS [Product Name],
    dp.category AS [Category],
    fs.quantity AS [Quantity],
    fs.sales AS [Sales],
    dp.price AS [Price]

FROM gold.fact_sales AS fs

LEFT JOIN gold.dimension_customers AS dc
    ON fs.customer_key = dc.customer_key

LEFT JOIN gold.dimension_products AS dp
    ON fs.product_key = dp.product_key

ORDER BY
    fs.order_date,
    fs.order_number;

