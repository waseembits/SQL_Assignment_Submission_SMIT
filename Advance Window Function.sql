--CRAETING THE DATABASE AND TABELS , AND THEN INSERTING INTO TABLES 

CREATE DATABASE NorthwindShop;
GO

USE NorthwindShop;
GO

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    email VARCHAR(100),
    full_name VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(30),
    registration_date DATE,
    channel_id INT,
    first_order_id INT,
    first_order_date DATE,
    last_order_id INT,
    last_order_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    ship_name VARCHAR(100),
    ship_address VARCHAR(150),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postalcode VARCHAR(20),
    ship_country VARCHAR(50),
    shipped_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    unit_price DECIMAL(10,2),
    discontinued BIT
);


CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50),
    description VARCHAR(200)
);


CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    unit_price DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(4,2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


CREATE TABLE channels (
    id INT PRIMARY KEY,
    channel_name VARCHAR(50)
);


INSERT INTO channels VALUES
(1, 'Website'),
(2, 'Mobile App'),
(3, 'Referral');


INSERT INTO customers VALUES
(1, 'john@example.com', 'John Doe', '123 Main St', 'London', NULL, 'E1 6AN', 'UK', '123456789', '2021-01-10', 1, 101, '2021-02-01', 103, '2021-03-15'),
(2, 'sara@example.com', 'Sara Smith', '45 High St', 'Paris', NULL, '75001', 'France', '987654321', '2021-02-12', 2, 102, '2021-02-20', 104, '2021-04-01'),
(3, 'ali@example.com', 'Ali Khan', '78 Liberty Rd', 'Berlin', NULL, '10115', 'Germany', '555666777', '2021-03-05', 3, 103, '2021-03-15', 105, '2021-04-10');


INSERT INTO orders VALUES
(101, 1, '2021-02-01', 500.00, 'John Doe', '123 Main St', 'London', NULL, 'E1 6AN', 'UK', '2021-02-05'),
(102, 2, '2021-02-20', 700.00, 'Sara Smith', '45 High St', 'Paris', NULL, '75001', 'France', '2021-02-25'),
(103, 3, '2021-03-15', 700.00, 'Ali Khan', '78 Liberty Rd', 'Berlin', NULL, '10115', 'Germany', '2021-03-18'),
(104, 2, '2021-04-01', 450.00, 'Sara Smith', '45 High St', 'Paris', NULL, '75001', 'France', '2021-04-05'),
(105, 3, '2021-04-10', 300.00, 'Ali Khan', '78 Liberty Rd', 'Berlin', NULL, '10115', 'Germany', '2021-04-12');
 
INSERT INTO categories VALUES
(1, 'Beverages', 'Soft drinks, coffees, teas'),
(2, 'Snacks', 'Chips, biscuits, nuts');


INSERT INTO products VALUES
(1, 'Green Tea', 1, 15.00, 0),
(2, 'Coffee Beans', 1, 25.00, 0),
(3, 'Potato Chips', 2, 5.00, 0);

INSERT INTO order_items VALUES
(101, 1, 15.00, 10, 0.00),  
(101, 2, 25.00, 14, 0.00),  
(102, 2, 25.00, 20, 0.00),  
(102, 3, 5.00, 40, 0.00),   
(103, 2, 25.00, 20, 0.00),  
(103, 3, 5.00, 40, 0.00),  
(104, 1, 15.00, 10, 0.00), 
(104, 3, 5.00, 60, 0.00),   
(105, 3, 5.00, 60, 0.00);   

-----------------------------EXERCISE 7--------------------------------------

WITH RankedOrders AS (
    SELECT 
        order_id,
        total_amount,
        order_date,
        DENSE_RANK() OVER (
            ORDER BY total_amount DESC, order_date ASC
        ) AS rank
    FROM orders
)
SELECT 
    rank,
    order_id,
    total_amount
FROM RankedOrders
WHERE rank <= 3
ORDER BY rank, order_date;


-----------------------------EXERCISE 8--------------------------------------

SELECT 
    order_id,
    customer_id,
    total_amount,
    LAG(total_amount) OVER (
        ORDER BY order_date
    ) AS previous_value,
    total_amount - LAG(total_amount) OVER (
        ORDER BY order_date
    ) AS delta
FROM orders
ORDER BY order_date;

-----------------------------EXERCISE 9--------------------------------------

SELECT 
    c.customer_id,
    c.full_name,
    o.order_id,
    o.order_date,
    o.total_amount,
    SUM(o.total_amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY o.order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_date;
