CREATE DATABASE zepto_sql
WITH OWNER = postgres
ENCODING = 'UTF8'
LC_COLLATE = 'en_US.UTF-8'
LC_CTYPE = 'en_US.UTF-8'
TEMPLATE template0;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category varchar(120),
name varchar(150) NOT NULL,
mrp NUMERIC(8,2),
discountedPercent Numeric(5,2),
availableQuantity integer,
discountedSellingPrice Numeric(8,2),
weightInGms Integer,
OutOfStock Boolean, 
quantity INTEGER
);

-- data exploration
-- count of rows
select count (*)from zepto;

--sample data
select * from zepto;

select * from zepto
limit 10;

--null values
Select * from zepto
where name is NULL
OR
category   is NULL
OR
mrp   is NULL
OR
discountedpercent is NULL
OR
availablequantity is NULL
OR
discountedsellingprice is NULL
OR
weightingms is NULL
OR
outofstock is NULL
OR
quantity is NULL;

--differnt product categories
select distinct category
from zepto
order by category;

select distinct category
from zepto
order by category desc;

SELECT COUNT(*) 
FROM zepto
WHERE category IS NOT NULL;

SELECT category, COUNT(*) 
FROM zepto
GROUP BY category;


--product in stock vs out of stock

select outofstock, count(sku_id)
from zepto
group by outofstock;


--product name present multiple times.

select name, count(sku_id) as "number of SKU's"
from zepto
group by name
having count (sku_id)>1
order by count(sku_id) desc ;


--data cleaning

select * from zepto
where mrp = 0 or discountedsellingprice = 0;


delete from zepto
where mrp = 0;

--convert paise into rupees

update zepto
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice / 100.0;

Select mrp, discountedsellingprice from zepto;


--1. Find the top 10 best value products based on the discount percentage.

Select  name, mrp, discountedpercent from zepto
order by discountedpercent desc
limit 10;

--2. What are the products with High MRP but out of stock.

select name, mrp from zepto
where outofstock = TRUE and mrp > 300 
order by mrp desc;

--3.Calculate Estimate revenue for each category

select category ,
sum(discountedsellingprice * quantity) AS Revenue
from zepto
group by category
order by revenue desc;

--4. Find all products where MRP is greater than 500 and discount is less than 10%.

select distinct name, mrp , discountedpercent from zepto
where mrp > 500 and discountedpercent <=10
order by mrp desc, discountedpercent desc;

--5. Indentify the top 5 categories offering the higest average discount percentage.

SELECT category,
ROUND(AVG(discountedpercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

--6.Find the price per gram for products above 100g and sort by best value.

SELECT distinct name, weightingms, discountedsellingprice, 
ROUND(discountedsellingprice / weightingms, 2) AS pri_per_gram
From Zepto
Where weightingms > 100
Order by pri_per_gram;

--7. Group the products into categories like low,medium, Bulk.
Select distinct name, weightingms , 
 CASE When weightingms < 1000 Then 'Low'
      When weightingms < 5000 then 'Medium'
      Else 'Bulk'
	  End AS Weight_Category
from zepto;

--8. What is the total inventory weight per category
Select category,
SUM (Availablequantity * weightingms) AS total_weight
from zepto
group by category
order by total_weight desc;















