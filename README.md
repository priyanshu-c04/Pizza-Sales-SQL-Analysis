# 🍕 Pizza Sales SQL Analysis

## 📌 Project Overview

This project analyzes pizza sales data using **MySQL** to uncover sales trends, product performance, customer ordering patterns, and revenue contribution across different pizza categories.

The analysis uses SQL concepts such as **aggregations, joins, subqueries, date/time functions, and window functions** to answer business-oriented questions from the sales data.

## 🛠️ Tools & Technologies

* MySQL
* SQL
* Git & GitHub

## 📂 Dataset

The dataset consists of four related tables:

* **orders** — Contains order date, order time, and order information.
* **order_details** — Contains pizza orders and quantities.
* **pizzas** — Contains pizza size and pricing information.
* **pizza_types** — Contains pizza names, categories, and related details.

## 🔍 Business Questions

The analysis answers the following questions:

1. What is the total number of orders placed?
2. What is the total revenue generated from pizza sales?
3. Which pizza has the highest price?
4. What is the most commonly ordered pizza size?
5. What are the top 5 most ordered pizza types?
6. Which pizza category has the highest quantity of pizzas ordered?
7. What is the distribution of orders across different hours of the day?
8. What is the category-wise distribution of pizzas?
9. What is the average number of pizzas ordered per day?
10. What are the top 3 pizza types based on revenue?
11. What percentage of total revenue is contributed by each pizza category?
12. How does cumulative revenue change over time?
13. What are the top 3 revenue-generating pizzas within each category?

## 📊 Key Analysis Areas

* Overall sales and revenue performance
* Top-selling pizzas
* Category-wise sales performance
* Customer ordering patterns by hour
* Revenue contribution by pizza category
* Revenue-based product ranking
* Category-wise product ranking using window functions
* Cumulative revenue analysis

## 📸 Selected Query Outputs

The `screenshots` folder contains selected outputs from important SQL queries that highlight key results and insights derived from the pizza sales data.

## 📁 Project Structure

```text
Pizza-Sales-SQL-Analysis/
│
├── README.md
├── pizza_sales_queries.sql
│
├── dataset/
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
│
└── screenshots/
    ├── total_revenue.png
    ├── top_pizzas_by_quantity.png
    ├── category_wise_quantity.png
    ├── orders_by_hour.png
    ├── category_revenue_contribution.png
    └── top_pizzas_by_category.png
```

## 💡 SQL Concepts Used

* Aggregate Functions
* `GROUP BY`
* `ORDER BY`
* `JOIN`
* Subqueries
* Date & Time Functions
* `ROUND()`
* `LIMIT`
* Window Functions
* `RANK()`
* `SUM() OVER()`

## 🚀 How to Use

1. Import the four CSV files from the `dataset` folder into MySQL.
2. Create the corresponding tables.
3. Select the `pizzahut` database.
4. Run the queries available in `pizza_sales_queries.sql`.
5. Compare the results with the selected outputs in the `screenshots` folder.
