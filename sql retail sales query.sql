CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,
    store_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100)
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(20)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(100),
    price NUMERIC(10,2)
);

COPY products(product_id, product_name, category, price)
FROM 'C:\New folder\New folder\All Excel Practice Files\Retail Sale Data\products.csv'
DELIMITER ','
CSV HEADER;

COPY orders(order_id, customer_id, store_id, order_date)
FROM 'C:\New folder\New folder\All Excel Practice Files\Retail Sale Data\orders.csv'
DELIMITER ','
CSV HEADER;

select * from customers;
select * from products;
select * from  orders;
select * from stores;
select * from order_items;
select * from categories;
select * from staffs;
select * from brands;
select * from stocks;
SELECT 
    SUM(oi.quantity * oi.list_price) AS total_sales
FROM order_items oi;

SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.list_price) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 10; 


SELECT 
    s.store_name,
    SUM(oi.quantity * oi.list_price) AS store_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN stores s
    ON o.store_id = s.store_id
GROUP BY s.store_name
ORDER BY store_sales DESC;

CREATE VIEW customer_spending AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders,
    SUM(oi.quantity * oi.list_price) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name;


CREATE VIEW inventory_status AS
SELECT 
    s.store_name,
    p.product_name,
    st.quantity AS stock_quantity
FROM stocks st
JOIN stores s
    ON st.store_id = s.store_id
JOIN products p
    ON st.product_id = p.product_id;

SELECT * FROM sales_summary;

CREATE LOGIN powerbi_user
WITH PASSWORD = 'PowerBI@123';
	
ALTER ROLE db_datareader
ADD MEMBER powerbi_user;

CREATE USER powerbi_user
WITH PASSWORD 'PowerBI@123

