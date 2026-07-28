CREATE TABLE staging_credit_data (
    customer_id INT PRIMARY KEY,
    age INT,
    sex VARCHAR(20),
    job INT,
    housing VARCHAR(50),
    saving_accounts VARCHAR(50),
    checking_account VARCHAR(50),
    credit_amount NUMERIC(10, 2),
    duration_months INT,
    purpose VARCHAR(100)
);

COPY staging_credit_data(customer_id, age, sex, job, housing, saving_accounts, checking_account, credit_amount, duration_months, purpose)
FROM 'C:\Users\Public\SQL stuff\german_credit_data.csv'
DELIMITER ','
CSV HEADER
NULL 'NA';

CREATE TABLE customer_profiles (
    customer_id INT PRIMARY KEY,
    age INT,
    sex VARCHAR(20),
    job_category INT,
    housing_status VARCHAR(50)
);

CREATE TABLE financial_assets (
    customer_id INT PRIMARY KEY,
    saving_account_status VARCHAR(50),
    checking_account_status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customer_profiles(customer_id)
);

CREATE TABLE credit_origination (
    loan_id SERIAL PRIMARY KEY,
    customer_id INT,
    credit_amount NUMERIC(12, 2),
    duration_months INT,
    purpose VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES customer_profiles(customer_id)
);

INSERT INTO customer_profiles (customer_id, age, sex, job_category, housing_status)
SELECT customer_id, age, sex, job, housing FROM staging_credit_data;

INSERT INTO financial_assets (customer_id, saving_account_status, checking_account_status)
SELECT customer_id, saving_accounts, checking_account FROM staging_credit_data;

INSERT INTO credit_origination (customer_id, credit_amount, duration_months, purpose)
SELECT customer_id, credit_amount, duration_months, purpose FROM staging_credit_data;

DROP TABLE staging_credit_data;