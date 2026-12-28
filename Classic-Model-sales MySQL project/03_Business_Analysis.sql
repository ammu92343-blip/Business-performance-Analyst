USE sales_analysis;

-- BUSINESS ANALYSIS
-- PROJECT : Sales_anlysis
-- Sales_backup

-- 1.SALES PERFORMANCE.

select max(priceeach) as max_price , productline
from sales
group by 2;

select  year(orderdate_clean) , round(sum(sales),2)
from sales_backup
group by 1
order by 2 desc;

select status,count(DISTINCT ordernumber) as total_orders , count(*) as total_orderlines
from sales_backup
group by 1;

select productline , round(sum(sales),2) as total_revenue
from sales 
group by 1;

select productline ,count(quantityordered) , round(sum(sales),2) as revenue
from sales
group by 1
order by 3 desc;

-- 2.Products performing below the average of total sales.

Select productline ,ROUND(sum(sales) , 2 ) as total_revenue
from sales_backup 
group by 1
Having ROUND(sum(sales) , 2) < (select  ROUND(Avg(sales) , 2) as Average_sales 
                                from sales_backup);


-- 3.Customer Performance.

select country , round(sum(sales),2) as total_revenue
from sales_backup
group by 1
order by 1 desc;

select territory , sum(quantityordered) as quantity_ordered , 
    ROUND(sum(sales) , 2) as revenue
from sales
group by 1 
order by 2 desc
limit 4;


select customername , count(ordernumber) , sum(quantityordered)
from sales_backup
group by 1
order by 2 asc
limit 5;

-- 4.Bottom 3 products by quantity.
 
select productline , sum(quantityordered) as Quantity_ordered
from sales_backup 
group by 1 
order by 2
limit 3;

select * from sales_backup;

-- 5.Year over Year sales.

with year_sales as (
    select year(orderdate_clean) as year , ROUND(sum(sales),2) as current_revenue
    from sales_backup
    group by 1
    ),
previous_year_revenue as(
	select year , current_revenue ,
       lag(current_revenue) over( order by year) as previous_revenue
	from year_sales
    group by 1 )
select  year , current_revenue , previous_revenue  , 
 round((current_revenue - previous_revenue )*100.0/previous_revenue , 2) as revenue_percentage
   from previous_year_revenue
   group by 1 ;
   
-- 6.TOP 3 Products across 3 years.

with most_productline as(
	select productline , year(orderdate_clean) as year , round(sum(sales) , 2) as total_revenue
          from sales_backup
          group by 1,2 ) ,
product as (
	select productline , year , total_revenue , 
        DENSE_RANK() over( PARTITION BY year
           order by total_revenue desc ) as RankOfProducts
	from most_productline )
select * from product
where RankOfProducts <= 3;



