USE sales;

-- CREATE TABLE sales
-- (
-- 	purchase_number INT AUTO_INCREMENT PRIMARY KEY,
--     date_of_purchase DATE,
--     customer_id INT,
--     item_code VARCHAR(10)
-- );

-- -- Another way of assinging PRIMARY KEY
-- CREATE TABLE sales
-- (
-- 	purchase_number INT AUTO_INCREMENT,
--     date_of_purchase DATE,
--     customer_id INT,
--     item_code VARCHAR(10),
-- PRIMARY KEY(purchase_number)
-- );


CREATE TABLE items
(
	item_code VARCHAR(255),
    item VARCHAR(255),
    unit_price NUMERIC(10, 2),
    company_id VARCHAR(255),
PRIMARY KEY(item_code)
);



CREATE TABLE companies
(
	company_id VARCHAR(255),
    company_name VARCHAR(255),
    headquaters_phone_number INT,
PRIMARY KEY(company_id)
);