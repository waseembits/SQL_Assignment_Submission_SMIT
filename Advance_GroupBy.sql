--CRAETING THE DATABASE AND TABELS , AND THEN INSERTING INTO TABLES 

CREATE DATABASE sportsclub;
GO

USE sportsclub;
GO

CREATE TABLE runner (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    main_distance INT NOT NULL, 
    age INT NOT NULL,
    is_female BIT NOT NULL      

CREATE TABLE event (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    city NVARCHAR(100) NOT NULL
);

CREATE TABLE runner_event (
    runner_id INT NOT NULL,
    event_id INT NOT NULL,
    PRIMARY KEY (runner_id, event_id),
    FOREIGN KEY (runner_id) REFERENCES runner(id),
    FOREIGN KEY (event_id) REFERENCES event(id)
);

INSERT INTO runner (name, main_distance, age, is_female)
VALUES ('John Doe', 5000, 28, 0),
       ('Jane Smith', 10000, 32, 1),
       ('Mike Brown', 21097, 35, 0), 
       ('Emily Davis', 42195, 29, 1),
       ('Chris Johnson', 10000, 22, 0);

INSERT INTO event (name, start_date, city)
VALUES ('London Marathon', '2025-04-13', 'London'),
       ('Warsaw Runs', '2025-05-20', 'Warsaw'),
       ('New Year Run', '2025-01-01', 'New York'),
       ('Paris Half Marathon', '2025-03-09', 'Paris');


-----------------------------EXERCISE 4------------------------------------

INSERT INTO runner_event (runner_id, event_id)
VALUES (1, 3),
       (2, 2), 
       (2, 4), 
       (3, 4), 
       (4, 1), 
       (5, 2), 
       (5, 3); 

SELECT 
    r.main_distance,
    COUNT(*) AS runners_number
FROM runner r
GROUP BY r.main_distance
HAVING COUNT(*) > 3;

-----------------------------EXERCISE 5------------------------------------

SELECT 
    e.name AS event_name,
    COUNT(re.runner_id) AS runner_count
FROM event e
LEFT JOIN runner_event re ON e.id = re.event_id
GROUP BY e.name;

-----------------------------EXERCISE 6--------------------------------------

SELECT 
    r.main_distance,
    SUM(CASE WHEN r.age < 20 THEN 1 ELSE 0 END) AS under_20,
    SUM(CASE WHEN r.age BETWEEN 20 AND 29 THEN 1 ELSE 0 END) AS age_20_29,
    SUM(CASE WHEN r.age BETWEEN 30 AND 39 THEN 1 ELSE 0 END) AS age_30_39,
    SUM(CASE WHEN r.age BETWEEN 40 AND 49 THEN 1 ELSE 0 END) AS age_40_49,
    SUM(CASE WHEN r.age >= 50 THEN 1 ELSE 0 END) AS over_50
FROM runner r
GROUP BY r.main_distance;
