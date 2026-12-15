Q30 Gross profit by sales channel1
    o.sales_channel,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue,
    ROUND(
        SUM(p.unit_cost_inr * oi.quantity), 2
    ) AS total_cost,
    ROUND(
        SUM(oi.line_total_inr)
        - SUM(p.unit_cost_inr * oi.quantity), 2
    ) AS gross_profit,
    ROUND(
        (
            SUM(oi.line_total_inr)
            - SUM(p.unit_cost_inr * oi.quantity)
        ) / NULLIF(SUM(oi.line_total_inr), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY o.sales_channel
ORDER BY gross_profit DESC;

Q29 - Monthly Gross Profit Trend
SELECT
    DATE_TRUNC('month', o.order_date) AS sales_month,
    ROUND(
        SUM(oi.line_total_inr), 2
    ) AS total_revenue,
    ROUND(
        SUM(p.unit_cost_inr * oi.quantity), 2
    ) AS total_cost,
    ROUND(
        SUM(oi.line_total_inr)
        - SUM(p.unit_cost_inr * oi.quantity), 2
    ) AS gross_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;

Q-28 Profitability Analysis by trend 
SELECT
    p.brand,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue,
    ROUND(
        SUM(p.unit_cost_inr * oi.quantity), 2
    ) AS total_cost,
    ROUND(
        SUM(oi.line_total_inr)
        - SUM(p.unit_cost_inr * oi.quantity), 2
    ) AS gross_profit,
    ROUND(
        (
            SUM(oi.line_total_inr)
            - SUM(p.unit_cost_inr * oi.quantity)
        ) / NULLIF(SUM(oi.line_total_inr), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.brand
ORDER BY gross_profit DESC
LIMIT 10;

Q-27 Gross Profit and Profit Margin by Category 
SELECT
    c.category_name,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue,
    ROUND(
        SUM(p.unit_cost_inr * oi.quantity),
        2
    ) AS total_cost,
    ROUND(
        SUM(oi.line_total_inr)
        - SUM(p.unit_cost_inr * oi.quantity),
        2
    ) AS gross_profit,
    ROUND(
        (
            SUM(oi.line_total_inr)
            - SUM(p.unit_cost_inr * oi.quantity)
        ) / NULLIF(SUM(oi.line_total_inr), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories c
    ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY gross_profit DESC;


Q-26 Return Rate by Product Category 
WITH sold AS (
    SELECT
        p.category_id,
        COUNT(oi.order_item_id) AS total_items_sold
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY p.category_id
),
returned AS (
    SELECT
        p.category_id,
        COUNT(DISTINCT r.order_item_id) AS returned_items
    FROM returns r
    JOIN order_items oi
        ON r.order_item_id = oi.order_item_id
    JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY p.category_id
)
SELECT
    c.category_name,
    COALESCE(s.total_items_sold, 0) AS total_items_sold,
    COALESCE(rt.returned_items, 0) AS returned_items,
    ROUND(
        COALESCE(rt.returned_items, 0)::numeric
        / NULLIF(s.total_items_sold, 0) * 100,
        2
    ) AS return_rate_percentage
FROM categories c
LEFT JOIN sold s
    ON c.category_id = s.category_id
LEFT JOIN returned rt
    ON c.category_id = rt.category_id
ORDER BY return_rate_percentage DESC;


Q-25 Most Common Return Reason 

SELECT
    return_reason,
    COUNT(return_id) AS total_returns,
    SUM(refund_amount_inr) AS total_refunds
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;

Q - 24 Top customers by Number of Returns 

SELECT
    o.customer_id,
    COUNT(r.return_id) AS total_returns,
    SUM(r.refund_amount_inr) AS total_refund
FROM returns r
JOIN order_items oi
    ON r.order_item_id = oi.order_item_id
JOIN orders o
    ON oi.order_id = o.order_id
GROUP BY o.customer_id
ORDER BY total_returns DESC
LIMIT 10;

Q - 23 Shipment Status Analysis 

SELECT
    shipment_status,
    COUNT(shipment_id) AS total_shipments
FROM shipments
GROUP BY shipment_status
ORDER BY total_shipments DESC;

Q - 22 Avg.Delivery Time by Carrier 

SELECT
    carrier,
    ROUND(
        AVG(delivered_date - shipped_date),
        2
    ) AS average_delivery_days,
    COUNT(shipment_id) AS total_shipments
FROM shipments
WHERE delivered_date IS NOT NULL
GROUP BY carrier
ORDER BY average_delivery_days ASC;


Q - 21 Shipping Carrier Analysis

SELECT
    carrier,
    ROUND(
        AVG(delivered_date - shipped_date),
        2
    ) AS average_delivery_days,
    COUNT(shipment_id) AS total_shipments
FROM shipments
WHERE delivered_date IS NOT NULL
GROUP BY carrier
ORDER BY average_delivery_days ASC;


Q - 20 Top Reviewers

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.review_id) AS total_reviews
FROM reviews r
JOIN customers c ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_reviews DESC
LIMIT 10;

Q-19 Lowest Rated Products 

SELECT
    p.product_name,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(r.review_id) AS total_reviews
FROM reviews r
JOIN products p ON r.product_id = p.product_id
GROUP BY p.product_name
HAVING COUNT(r.review_id) >= 3
ORDER BY average_rating ASC
LIMIT 10;

Q - 18 Avg.Review Rating by Category 

SELECT
    c.category_name,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(r.review_id) AS total_reviews
FROM reviews r
JOIN products p ON r.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY average_rating DESC;

Q - 17 Top Returned Products 

SELECT
    p.product_name,
    COUNT(r.return_id) AS total_returns,
    ROUND(
        SUM(r.refund_amount_inr), 2
    ) AS total_refund
FROM returns r
JOIN order_items oi
    ON r.order_item_id = oi.order_item_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_returns DESC
LIMIT 10;

Q - 16 Overall Return Rate 

SELECT
    COUNT(DISTINCT r.order_item_id) AS returned_order_items,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        COUNT(DISTINCT r.order_item_id)::numeric
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_percentage
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN returns r
    ON oi.order_item_id = r.order_item_id;

Q - 15 Return Analysis by Reason 

SELECT
    return_reason,
    COUNT(return_id) AS total_returns,
    ROUND(SUM(refund_amount_inr), 2) AS total_refund
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;

Q - 14 Payment Method Analysis 

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'payments'
ORDER BY ordinal_position;

Q - 13 Product Revenue Ranking 

SELECT
    p.product_name,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(oi.line_total_inr) DESC
    ) AS revenue_rank
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue_rank;

Q - 12 Top Customers by Sales Channel

WITH customer_sales AS (
    SELECT
        sales_channel,
        customer_id,
        SUM(total_amount_inr) AS total_spending
    FROM orders
    GROUP BY sales_channel, customer_id
),
ranked_customers AS (
    SELECT
        sales_channel,
        customer_id,
        total_spending,
        RANK() OVER (
            PARTITION BY sales_channel
            ORDER BY total_spending DESC
        ) AS customer_rank
    FROM customer_sales
)
SELECT
    sales_channel,
    customer_id,
    ROUND(total_spending, 2) AS total_spending,
    customer_rank
FROM ranked_customers
WHERE customer_rank <= 5
ORDER BY sales_channel, customer_rank;

Q - 11 Month-over-Month Revenue Growth 

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date) AS sales_month,
        SUM(total_amount_inr) AS monthly_revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
),
sales_growth AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        (
            (monthly_revenue - previous_month_revenue)
            / NULLIF(previous_month_revenue, 0)
        ) * 100,
        2
    ) AS growth_percentage
FROM sales_growth
ORDER BY sales_month;

Q - 10 Monthly Sales Analysis Using LAG()

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date) AS sales_month,
        SUM(total_amount_inr) AS monthly_revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        LAG(monthly_revenue) OVER (ORDER BY sales_month),
        2
    ) AS previous_month_revenue
FROM monthly_sales
ORDER BY sales_month;


Q - 9 Top 10 Highest-Spending Customers

SELECT
    customer_id,
    ROUND(SUM(total_amount_inr), 2) AS total_spending
FROM orders
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 10;

Q - 8 Monthly Revenue Analysis 

SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    ROUND(SUM(total_amount_inr), 2) AS monthly_revenue
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;


Q - 7 Top-Selling Products by Quantity 

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_units_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC
LIMIT 10;


Q-6 Revenue by Product Category 

SELECT
    c.category_name,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories c
    ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_revenue DESC;


Q-5 Salaes Channel Analysis 


SELECT
    sales_channel,
    COUNT(*) AS total_orders
FROM orders
GROUP BY sales_channel
ORDER BY total_orders DESC;


Q-4 Order Status Analysis 

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

Q-3 Average Order Value (AOV)

SELECT
    ROUND(AVG(total_amount_inr), 2) AS average_order_value
FROM orders;


Q - 2 Total Revenue Generated 

SELECT
    ROUND(SUM(total_amount_inr), 2) AS total_revenue
FROM orders;

Q - 1 Total Number of Orders 

SELECT
    COUNT(*) AS total_orders
FROM orders;




