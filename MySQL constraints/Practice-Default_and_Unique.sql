USE sales;

CREATE TABLE companies
(
	company_id VARCHAR(255),
    company_name VARCHAR(255),
    headquaters_phone_number VARCHAR(255),
PRIMARY KEY(company_id)
);

ALTER TABLE companies
ADD UNIQUE KEY(headquaters_phone_number);

ALTER TABLE companies
CHANGE COLUMN company_name company_name VARCHAR(255) DEFAULT "X";

DROP TABLE companies;