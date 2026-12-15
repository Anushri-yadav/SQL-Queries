# Write your MySQL query statement below
select p.product_id,p.new_price as price from products p
join 
(select distinct product_id,max(change_date) as date
from products 
where change_date<='2019-08-16'
group by product_id) t
on p.change_date=t.date and p.product_id=t.product_id
union 
select product_id,10 as price from products p
where product_id not in
(select product_id
from products 
where change_date<='2019-08-16')