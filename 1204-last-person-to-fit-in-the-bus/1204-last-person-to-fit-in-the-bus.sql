# Write your MySQL query statement below
select person_name 
from (
    select person_name,turn,
    sum(weight)  over (order by turn) as weight_sum
    from queue
) as t
where t.weight_sum<=1000 
order by t.turn desc 
limit 1;