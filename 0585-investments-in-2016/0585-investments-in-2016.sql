# Write your MySQL query statement below
-- select * from
-- (
--     select distinct pid,lat,lon from insurance
-- ) as t
select round(sum(tiv_2016),2) as tiv_2016  from
insurance 
where tiv_2015 not in
(
    select tiv_2015 from insurance
    group by tiv_2015
    having count(*)=1
)
and (lat,lon) in(
    select lat,lon from insurance
    GROUP BY lat, lon
    HAVING COUNT(*) = 1
)