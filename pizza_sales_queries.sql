-- 1. Retrieve the total number of orders placed.
USE pizzahut;

SELECT 
    COUNT(order_id)
FROM orders;


-- 2. Calculate the total revenue generated from pizza sales ?
USE pizzahut;

SELECT 
    SUM(order_details.quantity * pizzas.price) AS total_sales
FROM order_details
JOIN pizzas
    ON pizzas.pizza_id = order_details.pizza_id;


-- 3. Identify the highest prized pizza 
USE pizzahut;

SELECT 
    pizza_id,
    price
FROM pizzas
ORDER BY price DESC
LIMIT 1;


-- 4. Identify the most common pizza sizes ordered ?
USE pizzahut;

SELECT 
    size,
    COUNT(order_details_id) AS order_count
FROM pizzas
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY size
ORDER BY order_count DESC
LIMIT 1;


-- 5. List the top 5 most ordered pizza types along with their quantities ?
USE pizzahut;

SELECT 
    pizza_types.name,
    SUM(order_details.quantity) AS total
FROM pizzas
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
JOIN pizza_types
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.name
ORDER BY total DESC
LIMIT 5;


-- 6. Join the necessary tables to find the total quantity of each pizza category ordered.
USE pizzahut;

SELECT 
    pizza_types.category,
    SUM(order_details.quantity) AS quantity
FROM pizzas
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
JOIN pizza_types
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;


-- 7. Determine the distribution of orders by hours of the day 
USE pizzahut;

SELECT 
    HOUR(orders.order_time) AS hours,
    COUNT(order_id) AS total
FROM orders
GROUP BY hours
ORDER BY total DESC;


-- 8. Join relevant tables to find the category-wise distribution of pizzas.
USE pizzahut;

SELECT 
    pizza_types.category,
    COUNT(pizza_type_id)
FROM pizza_types
GROUP BY pizza_types.category;


-- 9. Group the orders by date and calculate the average number of pizzas ordered per day.
USE pizzahut;

SELECT 
    ROUND(AVG(quantity), 0) AS avg_pizzas_ordered_per_day
FROM (
    SELECT 
        orders.order_date,
        SUM(order_details.quantity) AS quantity
    FROM orders
    JOIN order_details
        ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date
) AS order_quantity;


-- 10. Determine the top 3 most ordered pizza types based on revenue.
USE pizzahut; 

SELECT 
    pt.name,
    SUM(od.quantity * p.price) AS revenue
FROM pizza_types AS pt
JOIN pizzas AS p
    ON p.pizza_type_id = pt.pizza_type_id
JOIN order_details AS od
    ON od.pizza_id = p.pizza_id
GROUP BY pt.name
ORDER BY revenue DESC
LIMIT 3;


-- 11. Calculate the percentage contribution of each pizza category to total revenue.
USE pizzahut;
SELECT 
    pizza_types.category,
    ROUND(
        SUM(order_details.quantity * pizzas.price) /
        (
            SELECT 
                ROUND(SUM(order_details.quantity * pizzas.price), 2)
            FROM order_details
            JOIN pizzas
                ON pizzas.pizza_id = order_details.pizza_id
        ) * 100,
        2
    ) AS revenue
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;


-- 12. Analyze the cumulative revenue generated over time.
USE pizzahut;
SELECT 
    order_date,
    SUM(revenue) OVER(ORDER BY order_date) AS cum_revenue
FROM (
    SELECT 
        orders.order_date,
        SUM(order_details.quantity * pizzas.price) AS revenue
    FROM order_details
    JOIN pizzas
        ON order_details.pizza_id = pizzas.pizza_id
    JOIN orders
        ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date
) AS sales;


-- 13. Determine the top 3 most ordered pizza types based on revenue for each pizza category.
SELECT 
    name,
    revenue,
    rn
FROM (
    SELECT 
        category,
        name,
        revenue,
        RANK() OVER(
            PARTITION BY category 
            ORDER BY revenue DESC
        ) AS rn
    FROM (
        SELECT 
            pizza_types.category,
            pizza_types.name,
            SUM(order_details.quantity * pizzas.price) AS revenue
        FROM pizza_types
        JOIN pizzas
            ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN order_details
            ON order_details.pizza_id = pizzas.pizza_id
        GROUP BY pizza_types.category, pizza_types.name
    ) AS a
) AS b
WHERE rn <= 3;