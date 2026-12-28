-- DATA CLEANING

USE sales_analysis;
-- Creating a backup
create table sales_backup like sales;
insert into sales_backup
select * from sales;
select count(*) from sales_backup;

-- Replacing the empty strings
update sales_backup 
set 
addressline2 = NULLIF( addressline2 ,''),
state = NULLIF ( state , ''),
postalcode = NULLIF (postalcode , '') 
where addressline2 = '' or state = '' or postalcode = ''
limit 1000000;

select count(*) from sales_backup where state is null;

-- Converting string into date 
 Alter table sales_backup 
 add column orderdate_clean date;
 
update sales_backup 
set orderdate_clean = case when orderdate like '%/%' then date(STR_TO_DATE(orderdate ,'%m/%d/%Y %H:%i'))
                            when orderdate like '%-%' then date(STR_TO_DATE(orderdate ,'%d-%m-%Y %H:%i')) end
where orderdate is not null
limit 1000000;

describe sales_backup;

