USE sales;

CREATE TABLE customers
(
	customer_id INT AUTO_INCREMENT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email_address VARCHAR(255),
    number_of_complaints INT,
PRIMARY KEY(customer_id)
);

SELECT * FROM customers;

ALTER TABLE customers
ADD COLUMN gender ENUM('M', 'F') AFTER last_name;

# applying UNIQUE constraint to email_address
ALTER TABLE customers
ADD UNIQUE KEY(email_address);

# Applying DEFAULT constraint to column "number_of_complaints"
ALTER TABLE customers
CHANGE COLUMN number_of_complaints number_of_complaints INT DEFAULT 0;

INSERT INTO customers (first_name, last_name, gender)
VALUES ('Peter', 'Figaro', 'M');


# Dropping the DEFAULT constraint
ALTER TABLE customers
ALTER COLUMN number_of_complaints DROP DEFAULT;