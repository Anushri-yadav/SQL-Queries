# Write your MySQL query statement below
(select u.name as results from users u
join movieRating mr
on u.user_id=mr.user_id 
group by u.user_id
order by count(mr.rating) desc,name 
limit 1)
union all
(select mo.title as results from movies as mo
join movieRating mr
on mo.movie_id=mr.movie_id 
where year(created_at)=2020 and month(created_at)=2
group by mo.movie_id
order by avg(mr.rating) desc,title
limit 1) 