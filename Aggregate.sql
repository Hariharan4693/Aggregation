create database nfdb;
use nfdb;

CREATE TABLE Orders_Unnormalized (
  order_id INT,
  customer_name VARCHAR(50),
  product1 VARCHAR(50),
  product2 VARCHAR(50),
  product3 VARCHAR(50)
);

INSERT INTO Orders_Unnormalized VALUES
(1, 'Ravi', 'Pen', 'Pencil', 'Eraser'),
(2, 'Meena', 'Book', NULL, NULL);

CREATE TABLE Orders_1NF (
  order_id INT,
  customer_name VARCHAR(50),
  product_name VARCHAR(50)
);

INSERT INTO Orders_1NF VALUES
(1, 'Ravi', 'Pen'),
(1, 'Ravi', 'Pencil'),
(1, 'Ravi', 'Eraser'),
(2, 'Meena', 'Book');

CREATE TABLE Customers (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'Ravi'),
(2, 'Meena');

CREATE TABLE Order_Products (
  order_id INT,
  product_name VARCHAR(50)
);

INSERT INTO Order_Products VALUES
(1, 'Pen'),
(1, 'Pencil'),
(1, 'Eraser'),
(2, 'Book');

CREATE TABLE Departments (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Sales');

CREATE TABLE Employees (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

INSERT INTO Employees VALUES
(101, 'Arun', 1),
(102, 'Meena', 2),
(103, 'Divya', 3);

CREATE TABLE Orders (
  order_id INT,
  product_name VARCHAR(50),
  price DECIMAL(10,2),
  quantity INT
);

INSERT INTO Orders VALUES
(1, 'Pen', 10, 5),
(2, 'Book', 50, 2),
(3, 'Pen', 10, 3),
(4, 'Pencil', 5, 10),
(5, 'Notebook', 40, 1);

SELECT AVG(price) AS average_price
FROM Orders;

SELECT 
  product_name,
  SUM(price * quantity) AS total_sales
FROM Orders
GROUP BY product_name;

SELECT 
  product_name,
  SUM(price * quantity) AS total_sales
FROM Orders
GROUP BY product_name
ORDER BY total_sales DESC;
