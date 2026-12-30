SELECT COUNT(*) AS total_orders, SUM(amount) AS total_revenue
FROM sales;

SELECT category,
       COUNT(*) AS item_count,
       SUM(amount) AS category_revenue,
       ROUND(AVG(amount), 2) AS avg_price
FROM sales
GROUP BY category;

SELECT city,
       COUNT(*) AS orders,
       SUM(amount) AS city_revenue
FROM sales
GROUP BY city
ORDER BY city_revenue DESC;

SELECT category, SUM(amount) AS category_revenue
FROM sales
GROUP BY category
HAVING SUM(amount) > 15000;

SELECT city,
       MAX(amount) AS highest_order,
       MIN(amount) AS lowest_order
FROM sales
GROUP BY city;
