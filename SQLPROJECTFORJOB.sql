--Create Database 

CREATE DATABASE ONLINEBOOKSTORE;

-- SWITCH TO THE DATABASE
\C ONLINEBOOKSTORE;

--CREATE TABLES
DROP TABLE IF EXISTS BOOKS;
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(150),
    genre VARCHAR(100),
    published_year INT,
    price NUMERIC(10,2),
    stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    country VARCHAR(150)
);

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    book_id INT REFERENCES books(book_id),
    order_date DATE,
    quantity INT,
    total_amount NUMERIC(10,2)
);

SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM orders;

--IMPORT DATA INTO BOOKS TABLE
COPY books(book_id, title, author, genre, published_year, price, stock)

SELECT * FROM books;


--IMPORT DATA INTO CUSTOMERS TABLE
COPY customers(customer_id, name, email, phone, city, country)
SELECT * FROM CUSTOMERS;

--IMPORT DATA INTO ORDERS TABLE
COPY orders(order_id, customer_id, book_id, order_date, quantity, total_amount)
SELECT * FROM ORDERS;

--1) RETRIVE ALL BOOKS IN THE "FICTION" GENRE:
SELECT *FROM BOOKS
WHERE GENRE='Fiction';

--2)Find books published after the year 1950:
select *from books;
where published_year>1950;

--3)list all the customers from the India:
select *from customers
where country='India';

--4)Show orders palced in november 2024:
select *from orders
where order_date between '2024-11-01' and '2024-11-30';

--5)Retrieve the total stock of books availiable:
select sum(stock) as Total_stock from books;

--6)Find the details of the most expensive book:
select *from books order by price asc;

--7)show all customers who ordered more than 1 quantity of a book:
select *from orders
where quantity>1;

--8)Retrieve all orders where the total amount exceeds $20:
select *from orders
where  total_amount>20;

--9) List all genres available in the books table:
select distinct  genre from books;

--10) Find the book with the lowest stock:
select *from books 
order by stock asc
limit 1;

--11) calculate the total  revenue generated from all orders:
select sum(Total_amount) as Revenue 
from orders;



-- Advanace Questions:

--1) Retrieve the total number of books sold for each genre:
select *from orders;

select b.genre,SUM(o.quantity) AS TOTAL_BOOKS_SOLD
from orders o
join Books b 
on o.book_id=b.book_id
group by b.genre;

--2) FIND THE AVERAGE PRICE OF BOOKS IN THE "FANTASY" GENRE:

SELECT AVG(PRICE) AS AVERAGE_PRICE
FROM BOOKS
WHERE GENRE = 'Fantasy';

--3)List customers who have placed at least 2 orders:
SELECT
    O.customer_id,
    C.name,
    COUNT(O.order_id) AS order_count
FROM orders AS O
JOIN customers AS C
ON O.customer_id = C.customer_id
GROUP BY O.customer_id, C.name
HAVING COUNT(O.order_id) >= 2;


--4) find the most  frequently orderd book:
select o.book_id,b.title, count(o.order_id) as order_count
from orders o
join books b on o.book_id=b.book_id
group by o.book_id,b.title
order by order_count desc
limit 1;

--5)show the top 3 most expensive books of "fantasy" genre:
select *from books
where genre = 'Fantasy'
order by price desc
limit 3;

--6)Retrieve the total quantity of books sold by each author:

SELECT
    b.author,
    SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_books_sold DESC;

--7)List the cities where customers who spent over $30 are located:

SELECT
    c.city,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city, c.name
HAVING SUM(o.total_amount) > 30
ORDER BY total_spent DESC;

--8)Find the customer who spent the most on orders:

SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;

--9) Calculate the stock remaining after fulfilling all orders:
SELECT
    b.book_id,
    b.title,
    b.stock AS original_stock,
    COALESCE(SUM(o.quantity), 0) AS books_sold,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM books b
LEFT JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY b.book_id;

