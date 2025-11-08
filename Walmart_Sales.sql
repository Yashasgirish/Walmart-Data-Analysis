create database walmart;
use walmart;

select * from sales;

SELECT time,
(CASE 
	WHEN `time` BETWEEN "00:00:00" AND "12:00:00" THEN "Morning"
	WHEN `time` BETWEEN "12:01:00" AND "16:00:00" THEN "Afternoon"
	ELSE "Evening" 
END) AS time_of_day
FROM sales;

ALTER TABLE sales ADD COLUMN time_of_day VARCHAR(20);

UPDATE sales
SET time_of_day = (
	CASE 
		WHEN `time` BETWEEN "00:00:00" AND "12:00:00" THEN "Morning"
		WHEN `time` BETWEEN "12:01:00" AND "16:00:00" THEN "Afternoon"
		ELSE "Evening" 
	END
);

SELECT date,
DAYNAME(date) AS day_name
FROM sales;

ALTER TABLE sales ADD COLUMN day_name VARCHAR(10);

UPDATE sales
SET day_name = DAYNAME(date);

SELECT date,
MONTHNAME(date) AS month_name
FROM sales;

ALTER TABLE sales ADD COLUMN month_name VARCHAR(10);

UPDATE sales
SET month_name = MONTHNAME(date);

-- Exploratory Data Analysis (EDA)
-- Generic Questions
-- 1.How many distinct cities are present in the dataset?

SELECT DISTINCT city FROM sales;

-- 2.In which city is each branch situated?
SELECT DISTINCT branch, city FROM sales;

-- Product Analysis

-- 1.What is the most common payment method?
SELECT payment, COUNT(payment) AS common_payment_method 
FROM sales GROUP BY payment ORDER BY common_payment_method DESC LIMIT 1;

-- 2.What is the total revenue by month?
SELECT month_name, SUM(total) AS total_revenue
FROM SALES GROUP BY month_name ORDER BY total_revenue DESC;

-- 3.Which month recorded the highest Cost of Goods Sold (COGS)?
SELECT month_name, SUM(cogs) AS total_cogs
FROM sales GROUP BY month_name ORDER BY total_cogs DESC;

-- 4.How many distinct product lines are there in the dataset?
SELECT COUNT(DISTINCT `Product line`) FROM sales;

-- 5.What is the most selling product line?
SELECT `Product line`, COUNT(`Product line`) AS most_selling_product
FROM sales
GROUP BY `Product line`
ORDER BY most_selling_product DESC
LIMIT 1;

-- 6.Which product line generated the highest revenue?
SELECT `Product line`, SUM(total) AS total_revenue
FROM sales GROUP BY `Product line` ORDER BY total_revenue DESC LIMIT 1;

-- 7.Which city has the highest revenue?
SELECT city, SUM(total) AS total_revenue
FROM sales GROUP BY city ORDER BY total_revenue DESC LIMIT 1;

-- 8.Which product line incurred the highest VAT?
SELECT `Product line`, SUM(vat) as VAT 
FROM sales GROUP BY `Product line` ORDER BY VAT DESC LIMIT 1;

-- 9.Retrieve each product line and add a column product_category, indicating 'Good' or 'Bad,'based on whether its sales are above the average.

ALTER TABLE sales ADD COLUMN product_category VARCHAR(20);

SELECT AVG(total) AS avg_total FROM sales;

UPDATE sales
SET product_category =
    CASE
        WHEN total >= 323 THEN 'Good'
        ELSE 'Bad'
    END;
    
-- 10.Which branch sold more products than average product sold?
SELECT branch, SUM(quantity) AS quantity
FROM sales GROUP BY branch HAVING SUM(quantity) > AVG(quantity) ORDER BY quantity DESC LIMIT 1;

-- 11.What is the most common product line by gender?
SELECT gender, `Product line`, COUNT(gender) total_count
FROM sales GROUP BY gender, `Product line` ORDER BY total_count DESC;

-- 12.What is the average rating of each product line?
SELECT `Product line`, ROUND(AVG(rating),2) average_rating
FROM sales GROUP BY `Product line` ORDER BY average_rating DESC;

-- Sales Analysis
-- 1.Number of sales made in each time of the day per weekday
SELECT day_name, time_of_day, COUNT(`Invoice ID`) AS total_sales
FROM sales GROUP BY day_name, time_of_day HAVING day_name NOT IN ('Sunday','Saturday') ORDER BY day_name DESC, time_of_day DESC;

SELECT day_name, time_of_day, COUNT(*) AS total_sales
FROM sales WHERE day_name NOT IN ('Saturday','Sunday') GROUP BY day_name, time_of_day;

-- 2.Identify the customer type that generates the highest revenue.
SELECT `Customer type`, SUM(total) AS total_sales
FROM sales GROUP BY `Customer type` ORDER BY total_sales DESC LIMIT 1;

-- 3.Which city has the largest tax value
SELECT city, SUM(`Tax 5%`) AS total_tax
FROM sales GROUP BY city ORDER BY total_tax DESC LIMIT 1;

-- Customer Analysis

-- 1.How many unique customer types does the data have?
SELECT COUNT(DISTINCT `Customer type`) as `Customer-type` FROM sales;


-- 2.How many unique payment methods does the data have?
SELECT COUNT(DISTINCT payment) as payment_methos FROM sales;

-- 3.Which is the most common customer type?
SELECT `Customer type`, COUNT(`Customer type`) AS common_customer
FROM sales GROUP BY `Customer type` ORDER BY common_customer DESC;

-- 4.Which customer type buys the most?
SELECT `Customer type`, SUM(total) as total_sales
FROM sales GROUP BY `Customer type` ORDER BY total_sales LIMIT 1;

SELECT `Customer type`, COUNT(*) AS most_buyer
FROM sales GROUP BY `Customer type` ORDER BY most_buyer DESC LIMIT 1;

-- 5.What is the gender of most of the customers?
SELECT gender, COUNT(*) AS all_genders 
FROM sales GROUP BY gender ORDER BY all_genders DESC LIMIT 1;

-- 6.What is the gender distribution per branch?
SELECT branch, gender, COUNT(gender) AS gender_distribution
FROM sales GROUP BY branch, gender ORDER BY branch;

-- 7.Which time of the day do customers give most ratings?
SELECT time_of_day, AVG(rating) AS average_rating
FROM sales GROUP BY time_of_day ORDER BY average_rating DESC LIMIT 1;

-- 8.Which time of the day do customers give most ratings per branch?
SELECT branch, time_of_day, AVG(rating) AS average_rating
FROM sales GROUP BY branch, time_of_day ORDER BY average_rating DESC;

-- 9.Which day of the week has the best avg ratings?
SELECT day_name, AVG(rating) AS average_rating
FROM sales GROUP BY day_name ORDER BY average_rating DESC LIMIT 1;

-- 10.Which day of the week has the best average ratings per branch?
SELECT  branch, day_name, AVG(rating) AS average_rating
FROM sales GROUP BY day_name, branch ORDER BY average_rating DESC;

SELECT * FROM sales;












