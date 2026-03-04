use ecommerce;


/*--------------------------------------------- Check for the Duplicate values in the aisles  table asile_id column ----------------------------------*/
select* from 
(select *,
dense_rank() over(partition by aisle_id) as duplicate_rec 
from aisles)t
where duplicate_rec > 1
;
/* -------------checking for the null values aisle_id--------------*/
select * from
aisles
where aisle_id is null or aisle is null;

/*------------------------------------------------Look for data quality issues in aisles table----------------------------------------*/
select aisle
from aisles
 where aisle != trim(aisle);
 
 
/*---------------------------------------Data cleaning looking for duplicate records values Department table  ---------------------------------------*/
select department_id ,count(department_id)
from departments
group by department_id
having count(department_id)>1;

/*-------------------------------Checking for the duplicate records in the deparment table department column---------------------------*/

select count(department)
from departments
group by department
having count(department)>1;

/* -------------------------------------------------checking null values-------------------------------------*/
select department_id, department from department s
where department_id is null or department is null;



/*------------------------------------- Data quality issue deparment table deparment column -----------------------------*/
select department
from departments
where department != trim(department);


/*----------------------------------------Data cleaning  checking for null records order_products__prior -----------------------------------*/
select *
from order_products__prior;

select *
from order_products__prior
where order_id is null or 
 product_id is null
 or add_to_cart_order is null;
/*--------------------because sometime same order_id and product_id can be repeated---------------*/

select product_id, order_id, count(*) repeated from order_products__prior
group by product_id, order_id
having count(*)>1 ;

select distinct eval_set from orders;


/*--------------------------------- checking duplicate records orders table----------------------------*/
select * from orders;

select count(*)
 from orders 
 group by order_id
 having count(*) > 1;
 
 
 /*---------checking for null or the less than zero value from the order table -----------*/
select count(*)
from orders
where days_since_prior_order is null or days_since_prior_order<0; 
 
 select order_dow , order_hour_of_day
 from orders
 where order_dow<0 or order_hour_of_day<0;
 
 /*-----------------------------Data Cleaning Products Table--------------------------------------------*/
 select * from products ;
 
select distinct product_name from products;


select product_id, count(product_id)
from products 
group by product_id
having count(product_id)>1;

/**--------------- Checking for null values for the primary key and foreign key  ---------------------------------------------------------**/
select* from 
products 
where product_id is null or
aisle_id is null or
department_id is null;

/*----------------------no any null value exist here product table ---------------------------------------*/

/*--------------------------- later i checked is any product name is repeated with the same name in product table -------------------*/
select product_name,count(product_name)
from products
group by product_name
having count(product_name)>1;


select * from (select  product_name , aisle_id, department_id,
dense_rank() over(partition by product_name, aisle_id , department_id) as duplicatet
from products 
)t
where duplicatet >1;

/* that means there are no duplicate products in our product table*/
select * from  products 
where product_name is null
or 
aisle_id is null 
or 
department_id is null;

/* no null records */

