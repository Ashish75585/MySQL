USE sales;

CREATE TABLE customers(
	customer_id INT,
	first_name VARCHAR(255),
    last_name VARCHAR(255),
    email_address VARCHAR(255),
    number_of_complaints INT,
PRIMARY KEY(customer_id)
);


-- Using ALTER to add UNIQUE KEY constraint
ALTER TABLE customers
ADD UNIQUE KEY(email_address);


-- Deleting the UNIQUE KEY constraint
ALTER TABLE customers
DROP INDEX email_address;
