
# Zomato SQL & Python Data Analysis Project

## Project Overview

This project analyzes Zomato customer, restaurant, menu, food, and order data using PostgreSQL and Python. The goal is to uncover business insights related to customer behavior, revenue trends, customer retention, restaurant performance, cuisine preferences, and city-wise sales performance.

## Tools & Technologies

* PostgreSQL
* pgAdmin 4
* Python
* Pandas
* SQLAlchemy
* Psycopg2
* GitHub

## Dataset Tables

### Users

* user_id
* name
* email
* password
* Age
* Gender
* Marital Status
* Occupation
* Monthly Income
* Educational Qualifications
* Family Size

### Orders

* order_date
* sales_qty
* sales_amount
* currency
* user_id
* r_id

### Restaurant

* id
* name
* city
* rating
* rating_count
* cost
* cuisine
* lic_no
* link
* address
* menu

### Menu

* menu_id
* r_id
* f_id
* cuisine
* price

### Food

* f_id
* item
* veg_or_non_veg

## Data Loading Using Python

Python was used to automate the import of CSV files into PostgreSQL.

### Libraries Used

* pandas
* sqlalchemy
* psycopg2

### Tasks Performed

* Connected Python to PostgreSQL
* Imported CSV datasets
* Loaded data into PostgreSQL tables
* Validated successful imports

## Data Cleaning

Performed data quality checks before analysis:

* Checked for NULL values across all tables
* Identified incomplete restaurant records
* Removed invalid records
* Detected duplicate records
* Validated order data
* Standardized missing food information

## Business Questions Solved

### Customer Analysis

1. How many new customers placed their first order each month?
2. Who are the top 10 customers based on total spending?
3. Which age group contributes the highest revenue?
4. How does revenue differ between male and female customers?
5. What percentage of customers place repeat orders?
6. How can customers be classified into High, Medium, and Low-value groups based on spending?
7. Which customers have not placed an order in the last 90 days and may be at risk of churn?

### Revenue Analysis

1. What was the total revenue generated each month?
2. How has revenue grown month-over-month?

### Restaurant Analysis

1. Which restaurants generate the highest revenue overall?
2. What are the top 3 restaurants in each city based on revenue?
3. Which restaurants perform above their city's average revenue?

### City Analysis

1. Which cities contribute the highest revenue and order volume?
2. What is the average order value across different cities?

### Cuisine Analysis

1. Which cuisines generate the highest number of orders?

## SQL Concepts Used

* Joins
* Common Table Expressions (CTEs)
* Aggregate Functions
* Window Functions
* CASE Statements
* Date Functions
* Ranking Functions
* Customer Segmentation
* Churn Analysis
* Revenue Analysis

## Key Insights

* Tirupati generated the highest overall revenue among all cities.
* Male customers contributed more revenue than female customers.
* Repeat customers represented a significant share of total customers.
* Several customers were identified as potential churn risks based on inactivity.
* Top-performing restaurants generated revenue above their city averages.
* Customer segmentation helped identify High, Medium, and Low-value customers.
* Revenue trends revealed growth opportunities across different months.
* Popular cuisines accounted for a large share of total orders.

## Project Structure

```text
Zomato-SQL-Data-Analysis/
│
├── README.md
├── Zomato_Data_Analysis.sql
└── Zomato.py
```

## Conclusion

This project demonstrates practical SQL and Python skills used in real-world Data Analytics, including data cleaning, exploratory analysis, customer segmentation, revenue analysis, churn detection, and business intelligence reporting. It showcases the use of PostgreSQL and Python to transform raw data into actionable business insights.
