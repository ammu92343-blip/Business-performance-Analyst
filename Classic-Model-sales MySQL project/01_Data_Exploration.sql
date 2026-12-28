/*
PROJECT: Sales Analysis using MySQL
DATABASE: sales_analysis
TABLE: sales
PHASE 1: DATA EXPLORATION
*/
USE sales_analysis;

-- 1.Total number of Records
select count(*) from sales;

-- 2. Understand Table Structure
describe sales;

/*
Need to change ORDERDATE datatype
*/

-- 3.Display sample Records
select * from sales 
limit 10;

/*
There are some of blank or null values in some columns .
Let's get understand.
*/

-- 4.check NULL values in the Table
select * from sales
where ORDERNUMBER IS NULL or
QUANTITYORDERED IS NULL or
PRICEEACH IS NULL or
ORDERLINENUMBER IS NULL or
SALES IS NULL OR
ORDERDATE IS NULL OR
STATUS IS NULL or
QTR_ID IS NULL OR
MONTH_ID IS NULL OR
YEAR_ID IS NULL OR
PRODUCTLINE IS NULL or
MSRP IS NULL OR
PRODUCTCODE IS NULL or
CUSTOMERNAME IS NULL OR
PHONE IS NULL or
ADDRESSLINE1 IS NULL OR
ADDRESSLINE2 IS NULL OR
CITY IS NULL OR 
STATE IS NULL OR
POSTALCODE IS NULL OR
COUNTRY IS NULL OR
TERRITORY IS NULL OR
CONTACTLASTNAME IS NULL OR
CONTACTFIRSTNAME IS NULL OR
DEALSIZE IS NULL;


-- 5.Finding the number of empty string values in each column
select count(case when ordernumber ='' then 1 end), 
count(case when quantityordered='' then 1 end),
count(case when priceeach ='' then 1 end),
count(case when orderlinenumber ='' then 1 end),
count(case when sales='' then 1 end),
count(case when orderdate ='' then 1 end),
count(case when status ='' then 1 end),
count(case when qtr_id ='' then 1 end),
count(case when month_id='' then 1 end),
count(case when year_id ='' then 1 end),
count(case when productline ='' then 1 end),
count(case when msrp ='' then 1 end),
count(case when productcode ='' then 1 end),
count(case when customername ='' then 1 end),
count(case when phone ='' then 1 end),
count(case when addressline1 ='' then 1 end),
count(case when addressline2 ='' then 1 end),
count(case when city='' then 1 end),
count(case when state ='' then 1 end),
count(case when postalcode ='' then 1 end),
count(case when country='' then 1 end),
count(case when territory ='' then 1 end),
count(case when contactlastname ='' then 1 end),
count(case when contactfirstname ='' then 1 end),
count(case when dealsize ='' then 1 end)
from sales;

/* 
Found that state,postalcode,addressline2 columns contain blank values.
*/
 
 
-- 6.Checking the Duplicate Records
select ordernumber,orderlinenumber,count(*) as duplicate_count
from sales
group by 1 ,2 
having count(*) >1;

 /* No duplicates found*/


-- 7.Exploring DISTINCT values
select distinct status from sales;
select distinct year_id from sales;
select distinct productline from sales;
select distinct state from sales;
select distinct city from sales order by city;
select distinct country from sales order by 1;
select distinct customername from sales order by 1;

-- 8.Numerical data exploration 
select min(sales) as min_sales,
max(sales) as max_sales,
ROUND((avg(sales)),2) as avg_sales,
ROUND((sum(sales)),2) as total_sales
from sales;

select min(quantityordered) as min_quantity,
max(quantityordered) as max_quantity,
ROUND((avg(quantityordered)),2) as avg_quantiy,
ROUND((sum(quantityordered)),2) as total_quantity
from sales;

select min(orderdate) as first_order_date,
max(orderdate) as last_order_date
from sales;

/* 
Found that orderdate has to cleaned 
*/

select min(orderdate) , max(orderdate)
from sales;

select orderdate,count(ordernumber)
from sales group by 1 order by 1 limit 10;


-- 9.Checking Zero or Negative values
select * from sales 
where sales <= 0;
