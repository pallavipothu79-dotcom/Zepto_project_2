DROP TABLE IF EXISTS zepto;

CREATE TABLE zepto (
  category VARCHAR(120),
  name VARCHAR(150) NOT NULL,
  mrp NUMERIC(8,2),
  discountPercent NUMERIC(5,2),
  availableQuantity INTEGER,
  discountedSellingPrice NUMERIC(8,2),
  weightInGms INTEGER,
  outOfStock BOOLEAN,
  quantity INTEGER
);
--data exploration

--count of rows
select count(*) from zepto;

--sample data 
select*from zepto
limit 10;

--null values
select*from zepto
where category IS NULL
or
name IS NULL
or
mrp IS NULL
or
discountpercent IS NULL
or
availablequantity IS NULL
or
discountedsellingprice IS NULL
or
weightingms IS NULL
or
outofstock IS NULL
or
quantity IS NULL;

--different product categorires
select distinct category
from zepto
order by category;

--products in stock vs out of stock
select outofstock,count(*)
from zepto
group by  outofstock;

--product name present multiple times
select name,count(*) as sku_id
from zepto
group  by name
order by sku_id desc;

--data cleaning
select*
from zepto
where mrp=0 or discountedsellingprice=0;

delete from zepto
where mrp=0
--convert paise to ruppes
update zepto
set mrp=mrp/100.0,discountedsellingprice=discountedsellingprice/100.0

select mrp,discountedsellingprice
from zepto

--data analysis
--1.Find the top 10 best value products based on the discount percentage
select  distinct name,mrp,discountpercent
from zepto
order by discountpercent desc
limit 10;
--2.what are the products with high mrp but out of stock
select  distinct name,mrp
from zepto
where outofstock='true' and mrp>300
order by mrp desc;
--3.Calculate Estimated Revenue for each category
select category,sum(discountedsellingprice*availablequantity) as total_revenue
from zepto
group by category
order by total_revenue;
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
select name, mrp,discountpercent
from zepto
where mrp>500 and discountpercent<10
order by mrp desc,discountpercent desc;
-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category,Round(avg(discountpercent),2) as avg_discountpercentage
from zepto
group by category
order by avg(discountpercent) desc
limit 5;
--Q6. Find the price per gram for products above 100g and sort by best value.
select name, weightingms,discountedsellingprice,Round(discountedsellingprice/weightingms,2) as price_per_gram
from zepto
where weightingms >100
order by price_per_gram;
--Q7.Group the products into categories like Low, Medium, Bulk.
select distinct name,weightingms,
CASE WHEN weightingms <1000 then 'low'
	WHEN weightingms >5000 then 'medium'
	 else 'bulk'
	 end as weight_category
from zepto;
----Q8.What is the Total Inventory Weight Per Category 
select category,sum(weightingms*availablequantity) as total_weight
from zepto
group by category
order by total_weight;


