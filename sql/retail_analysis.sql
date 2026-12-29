#Total revenue

SELECT SUM(Sales_amount) AS Total_Revenue
FROM retail_sales;  

#Total number of orders

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM retail_sales;

#Monthly revenue

SELECT
    strftime('%Y-%m', order_date) AS month,
    SUM(sales_amount) AS revenue
FROM retail_sales
GROUP BY month
ORDER BY month;

#Category performance

SELECT
    category,
    SUM(sales_amount) AS revenue
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;

#Top 10 product

SELECT
    product_name,
    SUM(sales_amount) AS revenue
FROM retail_sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

#region performance

SELECT
    region,
    SUM(sales_amount) AS revenue
FROM retail_sales
GROUP BY region
ORDER BY revenue DESC;


