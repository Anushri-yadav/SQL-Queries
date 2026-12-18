# Write your MySQL query statement below
select 
product_name,
sum(unit) as unit
 from products p
inner join orders o
on p.product_id=o.product_id
where month(o.order_date)=2 and year(o.order_date)=2020
group by product_name
having unit>=100