
-- 9. Write a query to get total sales amount grouped by salesperson.
-- 10. Join the sales and products table and show product name with sales quantity.
-- 11. Get the top 5 products by total sales.
-- 12. How do you get all orders placed after '2023-01-01'? 
-- 13. Write a query to find employees who manage other employees. 
-- 14. Retrieve customer details with their latest order date.
-- 15. Write a query to calculate total revenue grouped by product category. 
-- 16. How to find products that are discontinued and have stock quantity > 0?



-- -- 1. Write a query to select all columns from the employees table.

SELECT * 
FROM employees;

-- 2. How do you find all customers from the state 'Nevada'?

SELECT * 
FROM customers
WHERE state = 'Nevada';

-- 3. Write a query to count total sales in the sales table.

SELECT COUNT(*) AS total_sales
FROM sales;

-- 4. How to get all products where price is greater than 100? 

SELECT * 
FROM products
WHERE price > 100;

-- 5. Select employee names and their salaries from the employees table.

SELECT employee_name, salary
FROM employees;

-- 6. Write a query to insert a new record into the products table. 

select * from products

INSERT INTO products (product_id, product_name, price)
VALUES (102, 'Laptop', 250);

-- 7. How do you update the status of an order to 'Completed'?

UPDATE orders
SET status = 'Completed'
WHERE order_id = 5;

-- 8. Write a query to delete a customer with customer_id = 2.
DELETE FROM customers
WHERE customer_id = 2;


-- 9. Write a query to get total sales amount grouped by salesperson.

SELECT e.employee_name AS salesperson,
       SUM(s.quantity * p.price) AS total_sales_amount
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN employees e ON s.salesperson_id = e.employee_id
GROUP BY e.employee_name;

-- 10. Join sales and products table and show product name with sales quantity
SELECT p.product_name, s.quantity
FROM sales s
JOIN products p ON s.product_id = p.product_id;

-- 11. Get the top 5 products by total sales

SELECT p.product_name, SUM(s.quantity) AS total_quantity_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- 12. Get all orders placed after '2023-01-01'

👉 Assuming orders table has an order_date column.

SELECT *
FROM orders
WHERE order_date > '2023-01-01';

-- 13. Find employees who manage other employees

 -- For this, employees table needs a manager_id column (self-join).

SELECT DISTINCT m.employee_id, m.employee_name
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id;

-- 14. Retrieve customer details with their latest order date

SELECT c.customer_id, c.customer_name, MAX(o.order_date) AS latest_order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 15. Calculate total revenue grouped by product category


SELECT p.category, SUM(s.quantity * p.price) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category;

-- 16. Find products that are discontinued and have stock quantity > 0

SELECT product_id, product_name, stock_quantity
FROM products
WHERE discontinued = 1 AND stock_quantity > 0;

-- 19. Find sales with a discount greater than 0.15 and sort by total_sale descending

select * from sales

ALTER TABLE sales
ADD COLUMN customer_id INT;

UPDATE sales SET customer_id = 1 WHERE sale_id = 1;
UPDATE sales SET customer_id = 2 WHERE sale_id = 2;
UPDATE sales SET customer_id = 3 WHERE sale_id = 3;
UPDATE sales SET customer_id = 1 WHERE sale_id = 4;
UPDATE sales SET customer_id = 2 WHERE sale_id = 5;

ALTER TABLE sales
ADD COLUMN salesperson_id INT,
ADD COLUMN total_sale NUMERIC(10,2),
ADD COLUMN discount NUMERIC(4,2);

UPDATE sales SET salesperson_id = 201, total_sale = 750, discount = 0.10 WHERE sale_id = 1;
UPDATE sales SET salesperson_id = 202, total_sale = 500, discount = 0.20 WHERE sale_id = 2;
UPDATE sales SET salesperson_id = 203, total_sale = 300, discount = 0.05 WHERE sale_id = 3;
UPDATE sales SET salesperson_id = 201, total_sale = 200, discount = 0.25 WHERE sale_id = 4;
UPDATE sales SET salesperson_id = 202, total_sale = 120, discount = 0.18 WHERE sale_id = 5;


SELECT sale_id, product_id, customer_id, salesperson_id, total_sale, discount
FROM sales
WHERE discount > 0.15
ORDER BY total_sale DESC;

--20. Average salary of employees per department

select * from employees

ALTER TABLE employees
ADD COLUMN avg_salary NUMERIC(10,2);

UPDATE employees SET avg_salary = 45000 WHERE employee_id = 1;
UPDATE employees SET avg_salary = 55000 WHERE employee_id = 2;
UPDATE employees SET avg_salary = 48000 WHERE employee_id = 4;
UPDATE employees SET avg_salary = 65000 WHERE employee_id = 3;
UPDATE employees SET avg_salary = 65000 WHERE employee_id = 5;

SELECT avg_salary, AVG(salary) AS overall_avg_salary
FROM employees
GROUP BY avg_salary;


----21. Region that generated the highest total sales

select * from sales

ALTER TABLE customers
ADD COLUMN region VARCHAR(50);

UPDATE customers SET region = 'West' WHERE customer_id = 201;
UPDATE customers SET region = 'East' WHERE customer_id = 202;
UPDATE customers SET region = 'North' WHERE customer_id = 203;
UPDATE customers SET region = 'South' WHERE customer_id = 204;
UPDATE customers SET region = 'Central' WHERE customer_id = 205;


SELECT c.region, SUM(s.total_sale) AS total_sales
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_sales DESC
LIMIT 1;

--22. Customers who placed orders but have no sales

select * from customers

UPDATE customers SET region = 'West'   WHERE customer_id = 1;  -- Alice Green, California
UPDATE customers SET region = 'West'   WHERE customer_id = 2;  -- Bob Miller, Nevada
UPDATE customers SET region = 'South'  WHERE customer_id = 3;  -- Charlie White, Texas
UPDATE customers SET region = 'West'   WHERE customer_id = 4;  -- Diana King, Nevada
UPDATE customers SET region = 'South'  WHERE customer_id = 5;  -- Ethan Hill, Florida


ALTER TABLE customers
ADD COLUMN order_id int;

UPDATE customers SET order_id = 101 WHERE customer_id = 1;  -- Alice Green
UPDATE customers SET order_id = 102 WHERE customer_id = 2;  -- Bob Miller
UPDATE customers SET order_id = 103 WHERE customer_id = 3;  -- Charlie White
UPDATE customers SET order_id = 104 WHERE customer_id = 4;  -- Diana King
UPDATE customers SET order_id = 105 WHERE customer_id = 5;


SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN sales s ON o.order_id = s.order_id
WHERE s.sale_id IS NULL;

--23.	Write a subquery to find products that have never been sold.

SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;

--24.	How would you optimize a slow query joining customers and sales on customer_id?

CREATE INDEX idx_customers_customer_id ON customers(customer_id);
CREATE INDEX idx_sales_customer_id ON sales(customer_id);


--25. Rank salespersons by total sales amount

SELECT salesperson_id,
       SUM(total_sale) AS total_sales,
       RANK() OVER (ORDER BY SUM(total_sale) DESC) AS sales_rank
FROM sales
GROUP BY salesperson_id;








