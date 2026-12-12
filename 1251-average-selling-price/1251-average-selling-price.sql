# Write your MySQL query statement below
select p.product_id,
round(case when sum(u.units)=0 or sum(u.units)is null  then 0 else sum(p.price*u.units)/sum(u.units) end,2) as average_price
from prices as p
left join unitsSold as u
on p.product_id=u.product_id
and purchase_date between start_date and end_date
group by p.product_id