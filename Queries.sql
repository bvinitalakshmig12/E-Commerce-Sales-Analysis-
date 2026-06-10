select * from Customers;

select * from Products;

select * from Products where price > 10000;

select count(*) as Total_orders from Orders;

select min(price) Min_price from Products;

select max(price) Max_price from Products;

select avg(price) Avg_price from Products;

select * from Products order by salary desc limit 3;

select * from Orders o inner join Customers c on o.customer_id=c.customer_id;

select c.customer_name,o.order_id,p.product_name from Customers c inner join Orders o on c.customer_id=o.customer_id inner join products p on o.product_id=p.product_id;

select o.customer_id,p.price from Orders o left join Products p on o.product_id=p.product_id group by customer_id;

select product_id,sum(price) from Products group by product_id;

select * from Products group by category;

select product_name,sum(price) as Total_sales from Products group by category having sum(price)>50000;

select * from Products where price=(select max(price) as Max_price from Products);

with customer_sales as (select price from Products) select * from customer_sales;

select product_id,price,row_number() over(order by price desc)rn from Products;

select product_id,price,rank() over( order by salary desc)rnk from Products;

select product_id, price,dense_rank()over(order by salary desc)drnk from Products;

select * from(select product_id,price,dense_rank()over( order by price desc)drnk from Products)x  where drnk=1;





