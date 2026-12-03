SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';

select * from netflix_customers limit 10;

-- Total Customers
select count(*) as Total_Customers
from netflix_customers;

-- Active Customers
select count(*) as Active_Customers
from netflix_customers
where "Account_Status" = 'Active';

--Customers Subscription Plan
select "Subscription_Plan", count(*) as Customers
from netflix_customers
group by "Subscription_Plan"
order by customers desc;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'netflix_customers'
ORDER BY ordinal_position;

-- Total Revenue By Subscription Plan
SELECT
    "Subscription_Plan",
    COUNT(*) AS Total_Customers,
    SUM("Customer_Revenue") AS Total_Revenue
FROM netflix_customers
GROUP BY "Subscription_Plan"
ORDER BY Total_Revenue DESC;

-- Popular Genres
SELECT 
	"Genre", count(*) AS Views
FROM netflix_customers
GROUP BY "Genre"
ORDER BY Views desc;

-- Country-Wise Customers
SELECT
	"Country", COUNT(*) AS Customers
FROM netflix_customers
GROUP BY "Country"
ORDER BY Customers desc;


-- Device Usage
SELECT 
	"Device", count(*) AS Users
FROM "netflix_customers"
GROUP BY "Device"
ORDER BY Users desc;

-- Average Watch Hours By Plan
SELECT
    "Subscription_Plan",
    ROUND(AVG("Watch_Hours"::NUMERIC), 2) AS avg_watch_hours
FROM netflix_customers
GROUP BY "Subscription_Plan"
ORDER BY avg_watch_hours DESC;

-- Top 10 Customers By Revenue
SELECT 
	"Customer_Name" , "Customer_Revenue"
FROM netflix_customers
ORDER BY "Customer_Revenue" DESC
LIMIT 10;

-- Movie VS TV Show
SELECT
	"Content_Type" , COUNT(*) AS Total
FROM netflix_customers
GROUP BY "Content_Type";

-- Average Rating By Genre
SELECT 
	"Genre",
	ROUND(AVG("Avg_Rating"::NUMERIC),2) AS Avg_Rating
FROM netflix_customers
GROUP BY "Genre"
ORDER BY Avg_Rating DESC;

-- Account Status
SELECT 
	"Account_Status", COUNT(*) AS Customers
FROM netflix_customers
GROUP BY "Account_Status"
