--CRAETING THE DATABASE AND TABELS , AND THEN INSERTING INTO TABLES 

              ------------------EXERCISE 1--------------------------

create database sportswear;
GO

USE sportswear;
GO

CREATE TABLE color (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(50) NOT NULL,
    extra_fee DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE customer (
    id INT PRIMARY KEY IDENTITY(1,1),
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    favorite_color_id INT,
    FOREIGN KEY (favorite_color_id) REFERENCES color(id)
);

CREATE TABLE category (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(50) NOT NULL,
    parent_id INT NULL,
    FOREIGN KEY (parent_id) REFERENCES category(id)
);

CREATE TABLE clothing (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    size NVARCHAR(10) CHECK (size IN ('S','M','L','XL','2XL','3XL')),
    price DECIMAL(10,2) NOT NULL,
    color_id INT,
    category_id INT,
    FOREIGN KEY (color_id) REFERENCES color(id),
    FOREIGN KEY (category_id) REFERENCES category(id)
);

CREATE TABLE clothing_order (
    id INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT,
    clothing_id INT,
    items INT NOT NULL CHECK (items > 0),
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(id),
    FOREIGN KEY (clothing_id) REFERENCES clothing(id)
);

INSERT INTO color (name, extra_fee)
VALUES ('Red', 0), ('Blue', 2.50), ('Green', 0), ('Black', 1.00);

INSERT INTO category (name, parent_id)
VALUES ('Shirts', NULL), ('Pants', NULL), ('Sportswear', NULL);

INSERT INTO customer (first_name, last_name, favorite_color_id)
VALUES ('John', 'Doe', 2),   
       ('Jane', 'Smith', 1), 
       ('Mike', 'Brown', 4); 

INSERT INTO clothing (name, size, price, color_id, category_id)
VALUES ('T-Shirt', 'M', 20.00, 1, 1),   
       ('Hoodie', 'L', 35.00, 2, 3),    
       ('Track Pants', 'XL', 25.00, 4, 2); 

INSERT INTO clothing_order (customer_id, clothing_id, items, order_date)
VALUES (1, 2, 1, '2025-09-20'),  
       (2, 1, 2, '2025-09-21'),  
       (3, 3, 1, '2025-09-22');  

select * from clothing_order; --just for checking 

  -------------------------------EXERCISE 1--------------------------

SELECT DISTINCT
    cl.name AS clothes,
    col.name AS color,
    cu.last_name,
    cu.first_name
FROM clothing_order co
JOIN clothing cl   ON co.clothing_id = cl.id
JOIN color col     ON cl.color_id = col.id
JOIN customer cu   ON co.customer_id = cu.id
WHERE cu.favorite_color_id = cl.color_id
ORDER BY col.name ASC;


      ---------------------------EXERCISE 2-----------------------------

SELECT 
    cu.last_name,
    cu.first_name,
    col.name AS favorite_color
FROM customer cu
JOIN color col ON cu.favorite_color_id = col.id
LEFT JOIN clothing_order co ON cu.id = co.customer_id
WHERE co.id IS NULL;

       ---------------------------EXERCISE 3-----------------------------

SELECT 
    main.name AS category,
    sub.name AS subcategory
FROM category main
LEFT JOIN category sub 
    ON sub.parent_id = main.id
WHERE main.parent_id IS NULL;
