create schema ss1
create table products(
product_id serial primary key,
product_name varchar(50),
category varchar(50)
);
create table orders(
oder_id serial primary key,
product_id serial,
quantity int,
total_price decimal(10,2)
);

insert into products(product_id, product_name, category) values
(1, 'laptop dell', 'electronics'),
(2, 'iphone 15', 'electronics'),
(3, 'bàn học gỗ', 'furniture'),
(4, 'ghế xoay', 'furniture');

insert into orders(oder_id, product_id, quantity, total_price) values
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);


select
	p.category,
	sum(o.total_price) as total_sales,
	sum(o.quantity) as total_quantity
from products p
join orders o
	on p.product_id = o.product_id
group by p.category
having sum(o.total_price) > 2000
order by total_sales desc;

SELECT 
    p.product_name,
    SUM(o.total_price) AS total_revenue
FROM products p
JOIN orders o 
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.total_price) = (
    SELECT MAX(total_rev)
    FROM (
        SELECT SUM(total_price) AS total_rev
        FROM orders
        GROUP BY product_id
    ) t
);

SELECT 
    p.category,
    SUM(o.total_price) AS total_revenue
FROM products p
JOIN orders o 
    ON p.product_id = o.product_id
GROUP BY p.category;

-- Tập A: category có sản phẩm bán chạy nhất
SELECT p.category
FROM products p
JOIN orders o 
    ON p.product_id = o.product_id
GROUP BY p.category, p.product_id
HAVING SUM(o.quantity) = (
    SELECT MAX(total_qty)
    FROM (
        SELECT SUM(quantity) AS total_qty
        FROM orders
        GROUP BY product_id
    ) t
)

INTERSECT

-- Tập B: category có tổng doanh thu > 3000
SELECT p.category
FROM products p
JOIN orders o 
    ON p.product_id = o.product_id
GROUP BY p.category
HAVING SUM(o.total_price) > 3000;



