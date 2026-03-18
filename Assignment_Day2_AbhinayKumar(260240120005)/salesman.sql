CREATE TABLE salesman_data(
salesman_id INT PRIMARY KEY,
salesman_name VARCHAR(100) NOT NULL,
area_code INT UNIQUE,
sales_amt INT,
profit_amt INT,
CHECK(sales_amt > 5000 OR profit_amt > 700)
);