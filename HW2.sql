-- Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
-- Hiển thị: product_name, total_revenue
select 
	p.product_name,o.total_price as total_revenue
from products p 
join orders o on p.product_id = o.product_id
where o.total_price = (select max(total_price) from orders);
-- Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
select
	p.category,
	sum(o.total_price) as total_sales
from products p 
join orders o on p.product_id = o.product_id
group by p.category;
