/*
PIZZAMANIA: PIZZA SALES ANALYSIS (MySQL 8+)

Project Summary

Analysis of one year (2015) of pizza sales using SQL, Python and Power BI.

| Metric | Value |
|---|---|
| Total revenue | $817,860 |
| Total orders | 21,350 |
| Pizzas sold | 49,574 |
| Average order value | $38.31 |
| Pizzas per order | 2.32 |
*/

--  Q1. Retrieve the total number of orders placed?
select count(order_id) as total_orders from orders;

-- Q2. calculate the Total Revenue generated from pizza sales?
SELECT 
    round(sum(pizzas.price * order_details.Quantity),2) AS total_sales
FROM
    pizzas
        JOIN
    order_details
    ON pizzas.pizza_id = order_details.pizza_id;
    
-- Q3. identify the highest-priced pizza?-- 
SELECT 
    pizzas.price, pizza_types.name
FROM
    pizzas
        JOIN
    pizza_types ON pizzas.pizza_type_id = pizza_types.pizza_type_id
ORDER BY price DESC
LIMIT 1;

-- Q4. Identify the most common pizza size ordered?
SELECT 
    pizzas.size,
    COUNT(order_details.order_details_id) AS total_order
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY total_order DESC;
 
-- Q5. List the top 5 most ordered pizza types along with their quantity?
SELECT 
    pizza_types.name,
    SUM(order_details.quantity) AS count_orders
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY count_orders desc
LIMIT 5;
 
-- Q6. Join the necessary tables to find the total quantity of each pizza category?
SELECT 
    pizza_types.category,
    SUM(order_details.quantity) AS count_orders
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY count_orders DESC;
 
-- Q7. Determine the distribution of orders by hour of the day?-- 
SELECT 
    HOUR(order_time) AS hours, COUNT(order_id) AS order_count
FROM
    orders
GROUP BY hours;

-- Q8. Join relevant tables to find the category-wise distribution of pizzas?
SELECT 
    category, COUNT(name)
FROM
    pizza_types
GROUP BY category;

-- Q9. Group the orders by date and calculate the average number of pizzas ordered per day?
SELECT 
    AVG(quantity)
FROM
    (SELECT 
        orders.order_date, SUM(order_details.quantity) AS quantity
    FROM
        orders
    JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY order_date) AS order_quantity;

-- Q10. Determine the top 3 most ordered pizza types based on revenue?
SELECT 
    pizza_types.name,
    SUM(order_details.quantity * pizzas.price) AS revenue
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;

-- Q11. Average order value?
SELECT 
    ROUND(SUM(o.quantity * p.price) / COUNT(DISTINCT o.order_id),
            2) AS avg_order_value
FROM
    order_details o
        JOIN
    pizzas p ON p.pizza_id = o.pizza_id;
SELECT 
    COUNT(order_id)
FROM
    orders;
    
-- Q12. Percentage contribution of each category to total revenue?
SELECT pt.category,
       ROUND(SUM(od.quantity * p.price), 2) AS revenue,
       ROUND(100.0 * SUM(od.quantity * p.price) /
             SUM(SUM(od.quantity * p.price)) OVER (), 2) AS pct_of_total
FROM order_details od
JOIN pizzas p       ON p.pizza_id = od.pizza_id
JOIN pizza_types pt ON pt.pizza_type_id = p.pizza_type_id
GROUP BY pt.category
ORDER BY revenue DESC;


-- Q13. Best-selling and worst-selling pizza type (by quantity)
WITH sales AS (
    SELECT pt.name, SUM(od.quantity) AS qty
    FROM order_details od
    JOIN pizzas p       ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt ON pt.pizza_type_id = p.pizza_type_id
    GROUP BY pt.name
)
SELECT 'Best'  AS label, name, qty FROM sales WHERE qty = (SELECT MAX(qty) FROM sales)
UNION ALL
SELECT 'Worst' AS label, name, qty FROM sales WHERE qty = (SELECT MIN(qty) FROM sales);

-- Q14. Pizza types that generate high revenue but low volume (revenue rank vs quantity rank)
WITH t AS (
    SELECT pt.name,
           SUM(od.quantity) AS qty,
           SUM(od.quantity * p.price) AS revenue
    FROM order_details od
    JOIN pizzas p       ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt ON pt.pizza_type_id = p.pizza_type_id
    GROUP BY pt.name
)
SELECT name, qty, ROUND(revenue, 2) AS revenue,
       RANK() OVER (ORDER BY qty DESC)     AS qty_rank,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM t
ORDER BY revenue_rank;

-- Q15. Monthly revenue and month-over-month growth
WITH monthly AS (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
           SUM(od.quantity * p.price) AS revenue
    FROM orders o
    JOIN order_details od ON od.order_id = o.order_id
    JOIN pizzas p         ON p.pizza_id = od.pizza_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT month,
       ROUND(revenue, 2) AS revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month), 2) AS mom_growth_pct
FROM monthly
ORDER BY month;

/*
Key Findings

1. Two daily rush periods. 12:00-13:59 brings 23% of orders and 17:00-18:59 brings 22%.
2. Friday is the busiest day (3,538 orders). Sunday earns the least revenue.
3. Sales are fairly steady by month. July is highest (about $72.6K) and October lowest (about $64.0K).
4. Categories are balanced. Classic 26.9%, Supreme 25.5%, Chicken 24.0%, Veggie 23.7% of revenue.
5. Large is the leading size, with 38% of pizzas sold. XL and XXL together are about 1%.
6. Chicken pizzas lead revenue. Thai, Barbecue and California Chicken are the top three.
7. The Brie Carre is the weakest item (490 sold, about $11.6K).

Recommendations

- Plan more staff and prepared ingredients for the lunch and evening rushes, especially on Friday.
- Test combo offers in the slower 14:00-16:00 window and on Sunday.
- Review the Brie Carre (price, promotion or removal) and the XL/XXL sizes.
- Keep the top chicken pizzas always in stock and feature them in promotions.

Limitations: the data covers one year and has no cost information, so these results show revenue, not profit.
*/
