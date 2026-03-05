select * from orders;

/* ------------------------------------------Total Orders-------------------------------------------------*/
select count(*)
from orders
where order_id is not null;


/** --------------------------------------------Users with most Orders---------------------------- ------**/
select user_id, count(*) as total_orders
from orders
group by user_id
order by total_orders desc;

/* ----------------------------------------Most active day of the week ----------------------------------- */
select distinct order_dow 
from orders;


select count(*) Total_active_user_ ,case
when order_dow =0 then 'Sunday'
when order_dow= 1 then 'monday'
when order_dow = 2 then 'Tuesday'
when order_dow = 3 then 'Wednesday'
when order_dow = 4 then 'Thursday'
when order_dow = 5 then 'Friday'
when order_dow = 6 then 'Saturday'
end as day_of_week
from orders
group by day_of_week
order by count(*) desc;


select * from orders;
/*----------------------------------------------- Most Active Hour of  Day--------------------------------*/
select order_hour_of_day, count(*) as at_this_time_how_many_customer_did_order
from orders
group by order_hour_of_day order by at_this_time_how_many_customer_did_order desc; 



/* so here we got that mostly people do shopping in the time between 09- 12 then and 13-14 */



/* day since prior order plays important role agian that means how long have been customer not visited our website  
as we discussed its easy to keep old cusomter than fiding new*/
select *  from order_products__prior;

/* we will do the summation of the days_since prior_order and then will minus it from average*/
with bhakti_logic as( select * ,  avg(days_since_prior_order) over(partition by user_id) as average_days_per_user
from orders
where eval_set = 'prior')
select user_id, days_since_prior_order,average_days_per_user,round(days_since_prior_order - average_days_per_user,2),
case when round(days_since_prior_order - average_days_per_user,2) < 0 then 'wait'
else 'send notification to customer retention marketing needed'
end as user_status
 from (select user_id ,  days_since_prior_order, dense_rank() over(partition by user_id order by order_number desc) last_order , average_days_per_user
from bhakti_logic) t
 where last_order = 1;




/* after this we will analyze the product table   */
use ecommerce;
select product_id , count(product_id)
from order_products__prior 
group by product_id
order by count(product_id) desc;

/* that means product_id 24852 is mostly sold product from our website*/

select  product_name, count(product_name)
from order_products__prior pr
left join products p
on pr.product_id = p.product_id
group by product_name
order by count(product_name)  desc;

/*---------------------------------------Orders by Department-------------------------------------------*/
select department , count(pr.order_id)  as total_order_each_dept,
concat(round(count(pr.order_id) /sum(count(pr.order_id)) over() * 100,2),'%')  which_dept_has_more_sales
from products p
join aisles a
 on a.aisle_id = p.aisle_id
 join departments d
 on p.department_id = d.department_id
 join order_products__prior pr
 on p.product_id = pr.product_id
 group by d.department 
 order by count(pr.order_id) desc
 ; 
 
 /* which customer is buying which product repeatedly and from which department */
select pr.product_id,product_name, d.department, count(pr.product_id) as how_many_time_customer_ordered_same_product_from_us
 from  order_products__prior pr
left join products p
on pr.product_id = p.product_id
join departments d
on p.department_id=d.department_id
where reordered  = 1 
group by pr.product_id, p.product_name, department
order by count(product_id) desc
;



/*----------------------------------------------------Customer repeated purchases by product & department-------------------------------- */
select user_id, product_id, count(*)
from orders o
join order_products__prior pr
on o.order_id = pr.order_id
where reordered = 1
group by user_id, product_id
order by count(*) desc;

