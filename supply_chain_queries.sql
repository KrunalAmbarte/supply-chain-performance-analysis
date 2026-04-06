-- Supply Chain Performance Analysis
-- SQL Queries executed on SQLite database
-- Dataset: DataCo Smart Supply Chain | Records: 171,962

-- Q1: Late Delivery Rate by Shipping Mode
SELECT 
    "Shipping Mode",
    COUNT(*) AS total_orders,
    SUM("Is Late") AS late_orders,
    ROUND(AVG("Is Late") * 100, 2) AS late_rate_pct
FROM orders
GROUP BY "Shipping Mode"
ORDER BY late_rate_pct DESC;

-- Q2: Top 10 Most Profitable Categories
SELECT 
    "Category Name",
    COUNT(*) AS order_count,
    ROUND(AVG("Order Profit Per Order"), 2) AS avg_profit,
    ROUND(SUM("Order Profit Per Order"), 2) AS total_profit
FROM orders
GROUP BY "Category Name"
ORDER BY avg_profit DESC
LIMIT 10;

-- Q3: Loss Order Rate by Market
SELECT 
    Market,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN "Order Profit Per Order" < 0 THEN 1 ELSE 0 END) AS loss_orders,
    ROUND(SUM(CASE WHEN "Order Profit Per Order" < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS loss_rate_pct
FROM orders
GROUP BY Market
ORDER BY loss_rate_pct DESC;

-- Q4: Order Status with Avg Profit
SELECT 
    "Order Status",
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 2) AS pct_of_total,
    ROUND(AVG("Order Profit Per Order"), 2) AS avg_profit
FROM orders
GROUP BY "Order Status"
ORDER BY order_count DESC;

-- Q5: Revenue and Profit by Market
SELECT 
    Market,
    COUNT(*) AS orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM("Order Profit Per Order"), 2) AS total_profit,
    ROUND(SUM("Order Profit Per Order") * 100.0 / SUM(Sales), 2) AS profit_margin_pct
FROM orders
GROUP BY Market
ORDER BY total_revenue DESC;

-- Q6: Categories with Highest Avg Shipping Delay
SELECT 
    "Category Name",
    COUNT(*) AS orders,
    ROUND(AVG("Shipping Delay Days"), 2) AS avg_delay,
    ROUND(AVG("Is Late") * 100, 2) AS late_rate_pct
FROM orders
GROUP BY "Category Name"
HAVING avg_delay > 0.7
ORDER BY avg_delay DESC
LIMIT 10;