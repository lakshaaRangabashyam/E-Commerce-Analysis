create database ecommerce;
use ecommerce;
select*from ecommerce_data

-- 1.Top 5 most sold product
select product_category,sum(quantity) 
from ecommerce_data
group by product_category
order by sum(quantity) desc
limit 5

-- 2. which country gave highest revenue
select location,sum(total_spend) as Revenue
from ecommerce_data
group by location
order by sum(total_spend) desc
limit 1

-- 3.Highest revenue month
select month,sum(total_spend) as revenue
from ecommerce_data
group by month
order by sum(total_spend)desc
limit 1

-- 4. highest revenues year
select year,sum(total_spend)as revenue
from ecommerce_data
group by year
order by sum(total_spend)desc
limit 1

-- 5.maximum age group purchased
select age_group,sum(total_spend)as revenue
from ecommerce_data
group by age_group
order by sum(total_spend)desc
limit 2

-- 6.Products Selling Above Average Quantity
select product_category,sum(quantity) as total_quantity
from ecommerce_data group by product_category having sum(quantity)>(select avg(quantity) from ecommerce_data)

-- 7.Customers Spending More Than Average
select customer_id,sum(total_spend) as revenue
from ecommerce_data group by customer_id
having sum(total_spend)>(select avg(total_spend) from ecommerce_data)

