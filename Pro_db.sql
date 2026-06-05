



CREATE DATABASE IF NOT EXISTS pro_db;
USE pro_db;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(50) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE users_details (
    user_name VARCHAR(50),
    age INT,
    phone_no VARCHAR(15),
    city VARCHAR(50),
    door_no VARCHAR(50),
    pincode VARCHAR(10),
    state VARCHAR(50),
    email VARCHAR(100),
    password TEXT,
    FOREIGN KEY (user_name) REFERENCES users(user_name)
);

CREATE TABLE Account (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_type VARCHAR(30),
    balance DECIMAL(10,2),
    password VARCHAR(100),
    phone_no VARCHAR(15),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE Transaction (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_type VARCHAR(50),
    date DATE,
    amount DECIMAL(10,2),
    description TEXT,
    user_id INT,
    account_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Belongs (
    transaction_id INT,
    category_id INT,
    PRIMARY KEY (transaction_id, category_id),
    FOREIGN KEY (transaction_id) REFERENCES Transaction(transaction_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Budget (
    budget_id INT AUTO_INCREMENT PRIMARY KEY,
    start_date DATE,
    end_date DATE,
    budget_amount DECIMAL(10,2),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE Links (
    budget_id INT,
    category_id INT,
    PRIMARY KEY (budget_id, category_id),
    FOREIGN KEY (budget_id) REFERENCES Budget(budget_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Bill (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_type VARCHAR(50),
    amount DECIMAL(10,2),
    due_date DATE,
    status VARCHAR(20),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO users (user_name, password, email)
VALUES 
('john123', 'hashed_pass_1', 'john@example.com'),
('emma456', 'hashed_pass_2', 'emma@example.com');

INSERT INTO users_details (user_name, age, phone_no, city, door_no, pincode, state, email, password)
VALUES 
('john123', 28, '1234567890', 'New York', '221B', '10001', 'NY', 'john@example.com', 'hashed_pass_1'),
('emma456', 25, '0987654321', 'Los Angeles', '42A', '90001', 'CA', 'emma@example.com', 'hashed_pass_2');

INSERT INTO Account (account_type, balance, password, phone_no, user_id)
VALUES 
('Savings', 5000.00, 'acc_pass_1', '1234567890', 1),
('Checking', 3000.50, 'acc_pass_2', '0987654321', 2);

INSERT INTO Transaction (transaction_type, date, amount, description, user_id, account_id)
VALUES 
('Credit', '2025-04-01', 1000.00, 'Salary credited', 1, 1),
('Debit', '2025-04-03', 200.00, 'Grocery shopping', 2, 2);

INSERT INTO Category (name)
VALUES 
('Salary'),
('Groceries');

INSERT INTO Belongs (transaction_id, category_id)
VALUES 
(1, 1),
(2, 2);

INSERT INTO Budget (start_date, end_date, budget_amount, user_id)
VALUES 
('2025-04-01', '2025-04-30', 2000.00, 1),
('2025-04-01', '2025-04-30', 1500.00, 2);

INSERT INTO Links (budget_id, category_id)
VALUES 
(1, 1),
(2, 2);

INSERT INTO Bill (bill_type, amount, due_date, status, user_id)
VALUES 
('Electricity', 100.00, '2025-04-10', 'Unpaid', 1),
('Internet', 50.00, '2025-04-15', 'Paid', 2);

INSERT INTO Savings_Goals (goal_name, start_date, end_date, target_amount, current_savings, user_id)
VALUES 
('Buy Laptop', '2025-01-01', '2025-06-01', 1500.00, 500.00, 1),
('Trip to Japan', '2025-02-01', '2025-08-01', 3000.00, 1000.00, 2);

select * from Account;
select * from users;
ALTER TABLE Category CHANGE name category_name varchar(100);



