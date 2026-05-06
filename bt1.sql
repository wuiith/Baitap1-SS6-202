-- code sau khi sửa:

select city, sum(total_price) as revenue
from Bookings
where status = 'COMPLETED'
group by city
having sum(total_price) > 0;

-- code ban đầu sai vì các phép toán không được đặt ở mệnh đề WHERE
-- nên khi sửa lại code phải thêm HAVING vì cú pháp này sẽ chịu trách nhiệm xét điều kiện
