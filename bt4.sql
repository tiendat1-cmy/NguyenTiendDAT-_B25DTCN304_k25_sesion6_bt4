-- lọc trễ 
select hotel_id, count(*) total_orders ,avg (total_price) as avg_revenue
from bookings
group by hotel_id
having sum(case when status = 'COMPLETED' then 1 else 0 end) >= 50
	and	avg(case when status = 'COMPLETED' then total_price else 0 end ) > 3000000;
-- lọc sớm 
select hotel_id, count(*) total_orders ,avg (total_price) as avg_revenue
from bookings
where status = 'COMPLETED'
group by hotel_id
having count(*) >= 50
and avg (total_price) >3000000;
-- việc sử dụng where sẽ tối ưu hiệu năng trước khi dùng group by sẽ giảm bớt hơn dùng having để lọc muộn
