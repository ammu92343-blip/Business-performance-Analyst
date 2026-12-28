/*
-- Why 2005 has low performing low revenue comparing with other years ? 
*/

-- Months of respective YEARS 
 with monthly as (
   select year(orderdate_clean) as year, month(orderdate_clean) as months
   from sales_backup ) 
 select year , count(distinct months) 
 from monthly
 group by year;
 
-- Months of 2005
with monthly as (
     select year(orderdate_clean ) as year , month(orderdate_clean) as months , monthname(orderdate_clean) as monthnames
     from sales_backup ) , 
months_order as (
     select distinct months , year , monthnames ,
        DENSE_RANK() over ( partition by year
        order by months) as ranks
	from monthly )
select * from months_order 
where year in (2005);
-- (NOVEMBER month is missing in 2005)

-- Top 3 months by revenue across 3 years.
with monthly as (
       select month(orderdate_clean) as months , monthname(orderdate_clean) as monthnames , year(orderdate_clean) as year , ROUND(sum(sales) , 2) as total_sales 
       from sales_backup 
       group by 1,2,3
       order by 1 , 2 ) ,
monthly_revenue as (
       select months , year , total_sales , monthnames , 
          DENSE_RANK() over ( partition by year 
            order by total_sales desc ) as highest_revenue
		from monthly )
select * from monthly_revenue 
where highest_revenue in ( 1 ,2,3);
          
-- As we observe in the previous years i.e., in 2003,2004 NOVEMBER month has performed more revenue.
-- In 2005 there is no NOVEMBER month


-- 2005 Monthly Analysis 
select  month(orderdate_clean) as monthnum , monthname(orderdate_clean) as monthnames , year(orderdate_clean) as year ,  
	count(ordernumber) as NoOfOrders , ROUND(sum(sales),2 ) as total_sales , 
    ROUND(sum(quantityordered) , 2) as quantityordered 
from sales_backup
group by 1,2,3
having year in (2005)
order by monthnum;

-- Monthly revenue comparision 2004 VS 2005
select month(orderdate_clean) as months , monthname(orderdate_clean) as monthnames , 
    year(orderdate_clean) as year ,round(sum(sales) , 2) as total_sales 
from sales_backup
group by 1,2,3
having year in (2004,2005)
order by 1,3




