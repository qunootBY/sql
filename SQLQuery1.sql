

CREATE DATABASE Food_deliveryDB;

USE Food_deliveryDB;

CREATE TABLE restaurants (
    restaurant_id BIGINT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    restaurant_address VARCHAR(255),
    restaurant_phonenumber VARCHAR(20)
);

CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE menu_items (
    menu_item_id BIGINT PRIMARY KEY,
    item_name VARCHAR(100),
    item_price DECIMAL(10,2),
    available BIT,
    item_description VARCHAR(255),
    restaurant_id BIGINT,
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id BIGINT,
    restaurant_id BIGINT,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

CREATE TABLE order_items (
    order_id INT,
    menu_item_id BIGINT,
    PRIMARY KEY (order_id, menu_item_id),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (menu_item_id)
    REFERENCES menu_items(menu_item_id)
);

INSERT INTO restaurants VALUES
(1, 'Pizza House', 'Amman - Jordan', '0791111111'),
(2, 'Burger House', 'Irbid - Jordan', '0792222222'),
(3, 'Sushi World', 'Amman - Jordan', '0793333333');

INSERT INTO customers VALUES
(1, 'Ahmad', 'Ali', '0781111111', 'ahmad@gmail.com', 'Amman'),
(2, 'Sara', 'Omar', '0782222222', 'sara@gmail.com', 'Irbid'),
(3, 'Khaled', 'Hassan', '0783333333', 'khaled@gmail.com', 'Zarqa'),
(4, 'Lina', 'Mohammad', '0784444444', 'lina@gmail.com', 'Amman');

INSERT INTO menu_items VALUES
(1, 'Margherita Pizza', 5.00, 1, 'Cheese Pizza', 1),
(2, 'Pepperoni Pizza', 7.00, 1, 'Pepperoni Pizza', 1),
(3, 'Vegetable Pizza', 6.00, 1, 'Vegetable Pizza', 1),
(4, 'Cheese Burger', 4.50, 1, 'Classic Burger', 2),
(5, 'Chicken Burger', 5.50, 1, 'Chicken Burger', 2),
(6, 'French Fries', 2.00, 1, 'Crispy Fries', 2),
(7, 'Sushi Roll', 8.00, 1, 'Japanese Sushi', 3),
(8, 'Salmon Sushi', 10.00, 0, 'Fresh Salmon Sushi', 3);

INSERT INTO orders VALUES
(1, 1, 1),
(2, 2, 2),
(3, 1, 3),
(4, 3, 1),
(5, 4, 2);

INSERT INTO order_items VALUES
(1, 1),
(1, 2),
(2, 4),
(2, 6),
(3, 7),
(4, 3),
(4, 1),
(5, 5);


Select *
from customers;



Select *
from order_items;

Select *
from orders;

Select *
from restaurants;

Select *
from menu_items;
--1

SELECT
    order_id,
    SUM(item_price) AS total_price
FROM order_items
JOIN menu_items
ON order_items.menu_item_id = menu_items.menu_item_id
GROUP BY order_id
HAVING SUM(item_price) > (
    SELECT AVG(order_total)
    FROM (
        SELECT SUM(menu_items.item_price) AS order_total
        FROM order_items
        JOIN menu_items
        ON order_items.menu_item_id = menu_items.menu_item_id
        GROUP BY order_id
    ) AS average_orders
);




--2
Select *
From menu_items
WHERE item_price= ( Select MAX (item_price)
From menu_items);

--3

SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    orders.order_id
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_id = (
    SELECT MAX(order_id)
    FROM orders
);

--4

SELECT DISTINCT
    restaurants.restaurant_id,
    restaurants.restaurant_name
FROM restaurants
INNER JOIN orders
ON restaurants.restaurant_id = orders.restaurant_id;


--5
SELECT DISTINCT 
first_name, last_name
From customers;



--6



SELECT *
FROM menu_items
WHERE menu_item_id NOT IN (
SELECT menu_item_id
From order_items);

--7

SELECT 
customers.customer_id,
customers.first_name,
customers.last_name,
orders.order_id
From customers
Left Join orders
ON customers.customer_id=orders.customer_id;


--8
SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    orders.order_id
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;


---9
SELECT
    menu_items.menu_item_id,
    menu_items.item_name,
    menu_items.item_price
FROM menu_items
LEFT JOIN order_items
ON menu_items.menu_item_id = order_items.menu_item_id
WHERE order_items.menu_item_id IS NULL;