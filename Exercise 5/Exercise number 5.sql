---Advanced SQL NULL Functions

---Employees Table
CREATE TABLE Employees (
    employee_id INT,
    name STRING,
    department STRING,
    salary INT
);

INSERT INTO Employees VALUES
(1, 'Alice', 'HR', 5000),
(2, 'Bob', 'IT', NULL),
(3, 'Charlie', NULL, 7000),
(4, 'Dana', 'Finance', NULL);
---Question 2.1.1: Show all employees with their salary. If salary is NULL, display 0.

SELECT
    employee_id,
    name,
    COALESCE(salary, 0) AS salary_with_default
FROM Employees;

---Question 2.1.2 Show employee names with their department. If department is NULL, show "Not Assigned"
SELECT
    employee_id,
    name,
    COALESCE(department, 'Not Assigned') AS department_name
FROM Employees;

---Orders table
CREATE TABLE Orders (
    order_id INT,
    customer_id INT,
    delivery_date DATE
);

INSERT INTO Orders VALUES
(101, 201, '2024-12-01'),
(102, 202, NULL),
(103, NULL, '2024-12-03');

SELECT * FROM Orders;

---Question 2.1.3 
---Question: Find orders with NULL customer_id using ISNULL()
SELECT
    order_id,
    customer_id
FROM Orders
WHERE ISNULL(customer_id);

---Question 2.1.4 Show all orders. If delivery_date is NULL, show 'Pending'.
SELECT
    order_id,
    customer_id,
    COALESCE(CAST(delivery_date AS STRING), 'Pending') AS delivery_status
FROM Orders;

---Students Table
CREATE TABLE brightStudents (
    student_id INT,
    name STRING,
    grade INT
);
INSERT INTO brightStudents VALUES
(1, 'Ethan', 85),
(2, 'Maya', NULL),
(3, 'Olivia', 90);

---Question 2.1.5
---Question: Show all students and their grades. Replace NULL with 0.
SELECT
    student_id,
    name,
    COALESCE(grade, 0) AS final_grade
FROM brightStudents;

---Question 2.1.6 Count students who haven't been graded.
SELECT
    COUNT(*) AS not_graded_count
FROM brightStudents
WHERE grade IS NULL;

---Products Table
CREATE TABLE Products (
    product_id INT,
    name STRING,
    price DECIMAL(10,2),
    discount DECIMAL(10,2)
);

INSERT INTO Products VALUES
(501, 'Keyboard', 25, NULL),
(502, 'Mouse', 15, 5),
(503, 'Monitor', 100, NULL);

---Question 2.1.7 
---Question: Show product name, price, and final price after discount (assume 0 if discount is NULL)
SELECT
    product_id,
    name,
    price - COALESCE(discount, 0) AS final_price
FROM Products;

---Customers Table
CREATE TABLE Customers (
    customer_id INT,
    name STRING,
    email STRING
);

INSERT INTO Customers VALUES
(1, 'Linda', NULL),
(2, 'Joseph', 'joseph@mail.com'),
(3, 'Nia', NULL);

---Question 2.1.8 Question: Count how many customers have no email.
SELECT
    COUNT(*) AS missing_email_count
FROM Customers
WHERE email IS NULL;

---Question 2.1.9 Question: Show all customers with email. If NULL, display "No Email"
SELECT
    customer_id,
    name,
    COALESCE(email, 'No Email') AS email_display
FROM Customers;

 –-- Payments
 CREATE TABLE Payments (
    payment_id INT,
    method STRING,
    status STRING
);

INSERT INTO Payments VALUES
(301, 'Credit', NULL),
(302, 'PayPal', 'Success'),
(303, NULL, 'Failed');

---Question 2.1.10 (Q10)
---Question: Show payment details with method replaced by "Unknown" if NULL.
SELECT
    payment_id,
    COALESCE(method, 'Unknown') AS method_display,
    status
FROM Payments;

 –--Inventory Table
CREATE TABLE Inventory (
    item_id INT,
    item_name STRING,
    quantity INT
);

INSERT INTO Inventory VALUES
(1, 'Pen', NULL),
(2, 'Notebook', 150),
(3, 'Eraser', NULL);

---Question 2.1.11 (Q11)Question: Show items and their quantity (0 if NULL)
SELECT
    item_id,
    item_name,
    COALESCE(quantity, 0) AS quantity_checked
FROM Inventory;


---Employees_Extra Table
CREATE TABLE Employees_Extra (
    emp_id INT,
    bonus DECIMAL(10,2),
    commission DECIMAL(10,2)
);

INSERT INTO Employees_Extra VALUES
(1, NULL, 300),
(2, 100, NULL),
(3, NULL, NULL);

---Question 2.1.12 Show employee ID and the first available value among bonus or commission
SELECT
    emp_id,
    COALESCE(bonus, commission) AS first_available_reward
FROM Employees_Extra;

--- – Classes Table
CREATE TABLE Classes (
    class_id INT,
    subject STRING,
    room STRING
);

INSERT INTO Classes VALUES
(11, 'Math', NULL),
(12, 'Science', 'Lab A'),
(13, 'English', NULL);

---Question 2.1.13 Count classes that don't have a room assigned
SELECT
    COUNT(*) AS no_room_count
FROM Classes
WHERE room IS NULL;

---Attendance Table
CREATE TABLE Attendance (
    student_id INT,
    date DATE,
    status STRING
);
INSERT INTO Attendance VALUES
(1, '2025-04-01', NULL),
(2, '2025-04-01', 'Present'),
(3, '2025-04-01', 'Absent');

---Question 2.1.14 Show attendance records with status. Replace NULL with "Not Marked"
SELECT
    student_id,
    date,
    COALESCE(status, 'Not Marked') AS attendance_status
FROM Attendance;

---– Bank_Accounts
CREATE TABLE Bank_Accounts (
    account_id STRING,
    account_type STRING,
    balance DECIMAL(10,2)
);

INSERT INTO Bank_Accounts VALUES
('A1', 'Savings', NULL),
('A2', 'Current', 5000),
('A3', NULL, 2000);
---Question 2.1.15  Show account ID, account_type (or 'Unknown'), and balance (or 0)
SELECT
    account_id,
    COALESCE(account_type, 'Unknown') AS type_display,
    COALESCE(balance, 0) AS balance_checked
FROM Bank_Accounts;

--– Projects
CREATE TABLE Projects (
    project_id INT,
    title STRING,
    start_date DATE,
    end_date DATE
);

INSERT INTO Projects VALUES
(1, 'Website Revamp', '2025-01-10', NULL),
(2, 'Mobile App', NULL, '2025-06-01'),
(3, 'Data Migration', NULL, NULL);

---Question 2.1.16 Show all projects with a start date. If start_date is NULL, display 'TBD'
SELECT
    project_id,
    title,
    COALESCE(CAST(start_date AS STRING), 'TBD') AS start_display
FROM Projects;

--– Reviews Table
CREATE TABLE Reviews (
    review_id INT,
    product_id INT,
    comment STRING,
    rating INT
);

INSERT INTO Reviews VALUES
(1, 501, 'Great product', 4),
(2, 502, NULL, NULL),
(3, 503, 'Works fine', 3);
---Question 2.1.17 Display reviews showing comment (or 'No Comment') and rating (or 0)
SELECT
    review_id,
    product_id,
    COALESCE(comment, 'No Comment') AS comment_display,
    COALESCE(rating, 0) AS rating_display
FROM Reviews;

--- Suppliers Table
CREATE TABLE Suppliers (
    supplier_id INT,
    name STRING,
    phone STRING,
    alt_phone STRING
);

INSERT INTO Suppliers VALUES
(1, 'Global Goods', NULL, '123456789'),
(2, 'Best Supplies', '987654321', NULL),
(3, 'ValueSource', NULL, NULL);

---Question 2.1.18  Show the supplier contact number. Use COALESCE(phone, alt_phone, 'No Contact')
SELECT
    supplier_id,
    name,
    COALESCE(phone, alt_phone, 'No Contact') AS contact_number
FROM Suppliers;

 –--User_Settings
 CREATE TABLE User_Settings (
    user_id INT,
    theme STRING,
    language STRING,
    timezone STRING
);

INSERT INTO User_Settings VALUES
(1, NULL, 'English', NULL),
(2, 'Dark', NULL, 'UTC+1'),
(3, NULL, NULL, NULL);

---Question 2.1.19 Show all users and their preferences. Replace all NULLs with defaults
SELECT
    user_id,
    COALESCE(theme, 'Light') AS theme_set,
    COALESCE(language, 'English') AS language_set,
    COALESCE(timezone, 'UTC') AS timezone_set
FROM User_Settings;

 –-- Maintenance Table 
 CREATE TABLE Maintenance (
    record_id INT,
    machine_id STRING,
    issue STRING,
    technician STRING
);

INSERT INTO Maintenance VALUES
(1, 'M101', 'Overheating', NULL),
(2, 'M102', NULL, NULL),
(3, 'M103', 'Jammed', 'Alex');

---Exercise 2.1.20 Show the maintenance log with
SELECT
    record_id,
    machine_id,
    COALESCE(issue, 'Unknown Issue') AS issue_log,
    COALESCE(technician, 'Not Assigned') AS technician_name
FROM Maintenance;

