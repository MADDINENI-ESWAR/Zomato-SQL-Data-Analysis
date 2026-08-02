--Zomato data analysis

--DATA CLEANING
SELECT *
	FROM users
	WHERE user_id is NULL
		OR name is NULL

SELECT *
	FROM restaurant
	WHERE id IS NULL
		OR name IS NULL;

DELETE FROM restaurant
WHERE rating IS NULL
	AND cost IS NULL
	AND cuisine IS NULL
	AND lic_no IS NULL
	AND address IS NULL;

SELECT
    id,name,
    COUNT(*)
FROM restaurant
GROUP BY id,name
HAVING COUNT(*) > 1;

--Order table
SELECT *
	FROM orders
WHERE order_date IS NULL
	OR sales_qty IS NULL
	OR sales_amount IS NULL
	OR currency IS NULL
	OR user_id IS NULL
	OR r_id IS NULL;
	
SELECT 
	COUNT(*)AS missing_orders,
	SUM(sales_amount)as affected_revenue
FROM orders
WHERE r_id IS NULL;

SELECT 
	user_id,
	r_id,
	order_date,
	sales_amount,
	COUNT(*)
FROM orders
GROUP BY
	user_id,
	r_id,
	order_date,
	sales_amount
HAVING COUNT(*) >1;

--menu table
SELECT *
FROM menu
WHERE menu_id IS NULL
	OR r_id IS NULL
	OR f_iD IS NULL
	OR cuisine IS NULL
	OR price IS NULL;

SELECT 
	menu_id,
	r_id,
	f_id,
	cuisine,
	price,
	COUNT(*)
FROM menu
GROUP BY
	menu_id,
	r_id,
	f_id,
	cuisine,
	price
HAVING COUNT(*)>1;

--food table
SELECT * 
FROM food
WHERE f_id IS NULL
	OR item IS NULL
	OR veg_or_non_veg IS NULL;

UPDATE food
SET
	item='Unknown Item',
	veg_or_non_veg ='Unknown'
WHERE f_id ='fd413746';

SELECT 
	f_id,
	item,
	veg_or_non_veg,
	COUNT(*)
FROM food
GROUP BY
	f_id,
	item,
	veg_or_non_veg
HAVING COUNT(*) >1;

--Questions

--1.How many new customers placed their first order each month?

 	WITH first_order AS (
    	SELECT
        	user_id,
        	MIN(order_date::date) AS first_order_date
    	FROM orders
    	GROUP BY user_id
	)
	SELECT
    	DATE_TRUNC('month', first_order_date) AS month,
    	COUNT(*) AS new_customers
	FROM first_order
	GROUP BY month
	ORDER BY month;

--2.What was the total revenue generated each month?

	SELECT DATE_TRUNC('month',order_date::date)as month,
 		SUM(sales_amount)as total_revenue
	FROM ORDERS
	GROUP BY month
	ORDER BY month;

--3.Who are the top 10 customers based on total spending?

	WITH top_customers_spending as(
 		SELECT u.user_id,
			u.name,
			SUM(o.sales_amount)as total_spend
 		FROM users u
 		JOIN orders o
 			ON o.user_id = u.user_id
 		GROUP BY u.user_id,u.name
 	)
 	SELECT * FROM (
		SELECT *,
			DENSE_RANK()OVER(ORDER BY total_spend DESC)as rnk
			FROM top_customers_spending
	 )
 	WHERE rnk <=10;
	 
	          --OR
			  
 	SELECT u.user_id,
 		u.name,
 		SUM(o.sales_amount)as total_spending
 	FROM users u
 	JOIN orders o
 		on o.user_id = u.user_id
 	GROUP BY u.user_id,u.name
 	ORDER BY total_spending DESC
 	LIMIT 10;

--4.Which age group contributes the highest revenue?

	SELECT 
		CASE
			WHEN "Age" < 25 THEN 'under25'
			WHEN "Age" BETWEEN 25 AND 34 THEN '25-34'
			WHEN "Age" BETWEEN 35 AND 44 THEN '45-44'
			ELSE '55+'
		END AS age_group,
		sum(o.sales_amount) as total_amount
	FROM users u
	JOIN orders o
	ON o.user_id = u.user_id
	GROUP BY age_group
	ORDER BY total_amount DESC;

--5.How does revenue differ between male and female customers?

 	SELECT 
 		u."Gender",
 		SUM(O.sales_amount)as total_revenue
	FROM users u
 	JOIN orders o
 		ON o.user_id =u.user_id
 	GROUP BY u."Gender"
 	ORDER BY total_revenue DESC;


--6.Which cities contribute the highest revenue and order volume?

	SELECT
    	r.city,
    	SUM(o.sales_amount) AS total_revenue,
    	COUNT(*) AS total_orders
	FROM orders o
	JOIN restaurant r
    	ON o.r_id = r.id
	GROUP BY r.city
	ORDER BY total_revenue DESC;


--7.What is the average order value across different cities?

	SELECT
		r.city,
		ROUND(AVG(o.sales_amount),2) as Average_order_value
	FROM restaurant r
	JOIN orders o
		ON o.r_id = r.id
	GROUP BY  r.city
	ORDER BY Average_order_value DESC;

--8.Which restaurants generate the highest revenue overall?

	SELECT 
		r.name,
		SUM(o.sales_amount)as Total_revenue
	FROM restaurant r
	INNER JOIN orders o
		ON o.r_id = r.id
	GROUP BY r.name
	ORDER BY Total_revenue DESC;

--9.What are the top 3 restaurants in each city based on revenue?

	WITH Top_three_restaurant as (
		SELECT 
			r.name,
			r.city,
			SUM(o.sales_amount)as Total_revenue
		FROM restaurant r
		INNER JOIN  orders o
			ON o.r_id = r.id
		GROUP BY r.city,r.name
	)
	SELECT *
		FROM (
		SELECT
			city,
			name,
			Total_revenue,
		DENSE_RANK() OVER (PARTITION BY city ORDER BY Total_revenue DESC)as rnk
		FROM Top_three_restaurant
		)t
		WHERE rnk <= 3;

--10.Which restaurants perform above their city's average revenue?

	WITH more_than_avg as(
		SELECT
			r.city,
			r.name,
			SUM(o.sales_amount)as total_revenue
		FROM restaurant r
		INNER JOIN orders o
			ON r.id=o.r_id
		GROUP BY r.city	,r.name
	)
	SELECT * FROM(
		SELECT 
			city,
			name,
			total_revenue,
 			ROUND(AVG(total_revenue)OVER (PARTITION BY city),2)as city_avg
 		FROM more_than_avg
 		)t
 		WHERE total_revenue > city_avg


--11.Which cuisines generate the highest number of orders?

	SELECT 
		r.cuisine,
		COUNT(*)as no_of_orders
	FROM restaurant r
	INNER JOIN orders o
		ON r.id=o.r_id
	GROUP BY r.cuisine
	ORDER BY no_of_orders DESC
	LIMIT 5;

--12.What percentage of customers place repeat orders?

	WITH repeated_orders as (
		SELECT
			user_id,
			COUNT(*)as total_orders
		FROM orders
		GROUP BY user_id
	)
	SELECT ROUND(
			COUNT(CASE WHEN total_orders > 1 THEN 1 END)* 100.0/COUNT(*),2
			)as repeat_customer_percentage
	FROM repeated_orders

--13.How can customers be classified into High, Medium, and Low-value groups based on spending?

	WITH spending_range as(
		SELECT 
			user_id,
			SUM(sales_amount)as total_spending
		FROM orders
		GROUP BY user_id
	)
	SELECT 
		user_id,
		total_spending,
		CASE	
			WHEN total_spending < 2000 THEN 'LOW'
			WHEN total_spending BETWEEN 2000 AND 20000 THEN 'MEDUIM'
			ELSE 'HIGH'
		END AS total_range
	FROM spending_range;

--14.Which customers have not placed an order in the last 90 days and may be at risk of churn?

	WITH customer_last_order as (
		SELECT 
			user_id,
			MAX(order_date::date)as recent_date
		FROM orders
		GROUP BY user_id
	)
	SELECT 
		user_id,
		recent_date
	FROM customer_last_order
	WHERE recent_date <
	(
	SELECT MAX(order_date::date) - INTERVAL '90 days'
	FROM orders
	)
   	 ORDER BY recent_date

--15.How has revenue grown month-over-month?

	WITH monthly_revenue as (
		SELECT
			DATE_TRUNC('month',order_date::date)as month,
			SUM(sales_amount)as revenue
		FROM orders
		GROUP BY month
	),
	growth as (
	SELECT
		month,
		revenue,
	LAG(revenue)OVER(ORDER BY month)as previous_revenue
	FROM monthly_revenue
	)
   	SELECT
   		month,
		revenue,
	    ROUND((revenue-previous_revenue)*100.0/previous_revenue,2
		)as growth_percentage
   FROM growth
