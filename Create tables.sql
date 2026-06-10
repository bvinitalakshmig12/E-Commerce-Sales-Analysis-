create table Customers (customer_id integer primary key, customer_name text not null,city text not null, country text not null);

create table Products (product_id integer primary key, product_name text not null, category text not null, price integer not null);

create table Orders(order_id integer primary key, customer_id integer not null, product_id integer not null, quantity integer not null,order_date DATE not null);
