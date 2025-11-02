CREATE SCHEMA sales;
CREATE TABLE sales.Customers(
  customer_id SERIAL PRIMARY KEY,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  email varchar(100)  not null unique,
  phone varchar(20)
); 

CREATE TABLE sales.Products(
  product_id SERIAL PRIMARY KEY,
  product_name varchar(100) not null,
  price NUMERIC(10, 2) not null,
  stock_quantity int not null
);

CREATE TABLE sales.Orders(
  order_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES sales.Customers(customer_id),
  order_date date not null
)

CREATE TABLE sales.OrderItems(
  order_item_id SERIAL PRIMARY KEY,
  order_id INT REFERENCES sales.Orders(order_id),
  product_id INT REFERENCES sales.Products(product_id),
  quantity INT NOT NULL CHECK(quantity >=1)
)