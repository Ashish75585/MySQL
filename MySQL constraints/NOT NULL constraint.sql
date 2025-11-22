USE sales;

CREATE TABLE companies
(
	company_id VARCHAR(255),
	headquaters_phone_number VARCHAR(255),
    company_name VARCHAR(255) NOT NULL,
PRIMARY KEY(company_id)
);

# Droping the NOT NULL constraint
ALTER TABLE companies
MODIFY company_name VARCHAR(255) NULL;

# Applying NOT NULL constraint again
ALTER TABLE companies
CHANGE COLUMN company_name company_name VARCHAR(255) NOT NULL;

INSERT INTO companies (company_id, headquaters_phone_number, company_name)
VALUES ('1','2134456767', 'Company A');

SELECT * FROM companies;