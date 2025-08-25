-- ---------------------JOINING ACROSS Databases -----------------------

SELECT *
FROM payments pa
JOIN sakila.payment p
	ON pa.payment_id = p.payment_id;
    
    
SELECT client_id, customer_id
FROM payments pa
JOIN sakila.payment p
	ON pa.payment_id = p.payment_id;
    
    
    
USE sql_invoicing;

SELECT 
	pa.invoice_id,
    pa.amount,
    c.name,
    pm.name AS payment_mode -- here you're changing the key 'name' to be displayed as 'payment_mode' on the terminal
	FROM payments pa
JOIN clients c
	ON pa.client_id = c.client_id
JOIN payment_methods pm 
	ON pa.payment_method = pm.payment_method_id;
    
    
-- JOINING TABLE BY ITSELF------

USE store;
    
SELECT *
FROM customers c
JOIN customers cu -- because we're joining same table to itself     
    ON c.address = cu.state;
    
-- -----------JOINING ACCROSS MULTIBLE TABLE -------------------
    
-- --------------Join
-- orders with 
-- customers and
--  order staus table    
 
USE store; 
  
SELECT *
FROM orders o
JOIN customers c
	ON o.customer_id = c.customer_id
JOIN order_statuses os
	ON o.status = os.order_status_id;
    
    
SELECT 
        o.order_date,
        c.first_name,
        c.last_name,
        o.order_id,
        o.status,
        os.name AS status_meaning
FROM orders o
JOIN customers c
	ON o.customer_id = c.customer_id
JOIN order_statuses os
	ON o.status = os.order_status_id;
    
-- OUTER JOIN--------------

SELECT
	c.customer_id,
    c.first_name,
    o.order_id
FROM customers c 
JOIN orders o
	ON c.customer_id = o.customer_id;   -- if u follow the keys in the both table of orders and customers you'll notice that customer 1 has no order_id that's why it's not displayed in the terminal, that's why we used LEFT JOIN and RIGHT JOIN below to print everyth
    
SELECT
	c.customer_id,
    c.first_name,
    o.order_id
FROM customers c 
LEFT JOIN orders o  -- the left join here acts as the inner join that select all that customers that have orders and those customers that don't and tag those that don't have orders as NULL and displays it on the terminal
	ON c.customer_id = o.customer_id;
        
SELECT
	c.customer_id,
    c.first_name,
    o.order_id
FROM customers c 
RIGHT JOIN orders o				-- RIGHT JOIN only picks those customers that have orders and display them 
	ON c.customer_id = o.customer_id;
        
--  To see all the customers EVEN those without orders with do this 
SELECT
	c.customer_id,
    c.first_name,
    o.order_id
FROM orders o             -- switch customers to orders and put customers below unlike the previous above still using RIGHT JOIN 
RIGHT JOIN customers c
	ON c.customer_id = o.customer_id;
   
USE store;
   
SELECT
	p.product_id,				-- since there are 2 product_id in the 2 different tables(product and order_items) unique call out their key with thier ALIAS name , you're doing this because you're didn't use select all but individual keys in different tables so. so thoe that have similar key anmes should be seperate by the first letter of their table name as p.---, if not it will produce an error. but even though they don't have same key names still seperate them with thier table names as p. or c. to avoid confusing when detecting where you got this particular key name from   
    p.name,
    oi.quantity
FROM products p
LEFT JOIN order_items oi
	ON p.product_id = oi.product_id;
    

USE sql_invoicing;

SELECT
	p.date,
    p.amount,
    c.name AS client_name,
    pm.name AS payment_method
FROM payments p
JOIN clients c
	ON p.client_id = c.client_id
JOIN payment_methods as pm
		ON pm.payment_method_id = p.payment_id;
    
-- this above can be expressed as same below using the USING keyword in line 23 which will make us omit line 24
    
SELECT
	p.date,
    p.amount,
    c.name AS client_name,
    pm.name AS payment_mode
FROM payments p
JOIN clients c USING (client_id)			-- client_id here is the common key name between the 2 table names
JOIN payment_methods as pm
		ON pm.payment_method_id = p.payment_id;    
USE store;
        
INSERT INTO shippers
VALUES (DEFAULT, 'shipper1'),
		(DEFAULT, 'shipper2'),  -- Nothing is in shipper2, 3, and shipper4 table that's why it's display shipper2, 3, and 4. when your're done inserting you highlight first the data under INSERT with insert and run it before highlighting the SELECT and FROM statement under it
		(DEFAULT, 'shipper3'),
		(DEFAULT, 'shipper4');



SELECT *		-- select here means get all data from shippers table ,* here means use all columns 
FROM shippers;  		-- FROM here means get the rows from the shippers table 
    
    
-- Creating a Copy of a Table from existing table and giving it it's own name     

CREATE TABLE new_orders AS   	-- we're creating another new table with a name called new_orders from SQL database. The new table takes whatever data in the old table while the old the table remains the same, and we're adding new data into the new table which will not be replicated or appear in the old table   
SELECT* FROM orders;			-- to see the new_order table created in schema, click the refresh icon in the schema
    
SELECT* FROM new_orders;			-- to clear all data , rows or columns in the new_orders table you right click the new_orders table on schema you'll see truncate table and this will clear all data, leaving the rows and columns name empty without data in the table 
    
SELECT*
FROM orders    
WHERE order_date<'2019-01-01';		-- this is to see orders before before the date 2019, note the date is inputted in string 
    
INSERT INTO new_orders				-- we want to insert the output abovefrom the speculated date as shown in orders table into our new_orders table by using the INSERT INTO keyword and then highlight it and run the whole of it and the go back and run this too 'SELECT* FROM new_orders;' to display

SELECT *
FROM orders    
WHERE order_date<'2019-01-01';

-- UPDATING EXISTING TABLE  meaning add new data that comes in into an existing table

UPDATE payments			-- specify the table you want to update by double clicking on the database name it is found which is 'sql_invoicing'
SET date='2018-08-01', amount= 40.02, payment_method=1
WHERE payment_id= 2;			-- tHIS is the row aka record in the payment table you want to update the data

    
SELECT*
FROM payments;

UPDATE invoices
SET payment_total= 10, payment_date= due_date		-- this due_date is same date from the invoices table
WHERE invoice_id = 5;    
    
SELECT*
FROM invoices;

-- UPDATING Muliple Records in AN EXISTING table i.e whenever a client pay for a product anywhere that client name appears it should show it has paid for that amount

UPDATE invoices
SET payment_total = 100
WHERE client_id IN (5,3);			-- here we say wherever client_id is find in column or record 5 and 3 update that figure of row of client_id  

SELECT*
FROM invoices;



-- --------------------VIEW -----------------------------------
USE sql_hr;

CREATE VIEW new_employee     				-- when you do this you create another view in the view tabs under table in sql_hr. it's not a new data but some data you filtered from the empoyees table
AS
SELECT * FROM employees
WHERE job_title NOT LIKE '%VP%' AND reports_to IS NOT NULL;	-- want to create another table from employees that anyone that's not VP will dislay and those that in the job_title so we acheive that using the NOT LIKE keyword and we want don't want those that don't report to someone to show that's why we use 'IS NOT NULL' keyword, that's we don't want the 'reports_to' column to have a NULL 

-- --------------------------USING VIEWS that was CREATED  -------------------------
SELECT * FROM new_employee;   		-- just do this and run it you'll see your data

SELECT first_name,
		last_name,
        salary,		-- thisis the former salary
        FORMAT((salary * 0.05)+salary,1) AS salary_increase    -- new salary increase key we just created and the format with ,1 or whichever number is where you want the decimal point of the new salary increase to be  
         
FROM new_employee;

-- HOW TO ALTER AN EXISTING VIEW data you've created earlier in view 
USE sql_hr;

ALTER VIEW new_employee		-- we've created 
AS

SELECT * FROM employees
WHERE job_title NOT LIKE '%VP%'	AND reports_to IS NOT NULL AND salary > 70000;

SELECT * FROM new_employee;				-- select star '*' means select all keys and columns including the values in new_employee table

-- --------------------DROP VIEW-----------------------
DROP VIEW new_employee;
        
USE sql_hr;
        
CREATE TABLE new_employee(
							name VARCHAR(45) NOT NULL,
                            occupation VARCHAR(35) NOT NULL,
                            working_date date,
                            working_hours VARCHAR(10)
						);
                        
-- --------------------Execute the below statement to insert the records into the employee table 
INSERT INTO new_employee
VALUES
		('Robin', 'Scientist', '2020-10-04', 5),
        ('Warner', 'Engineer', '2020-10-04', 7),
        ('Peter', 'Actor', '2020-10-04', 13),
		('Marco', 'Engineer', '2020-10-04', 11),
		('Brayden', 'Teacher', '2020-10-04', 9),
		('Antonia', 'Business', '2020-10-4', 11);
        
SELECT * FROM new_employee;
                            
-- sql data summarisation or Aggregate function--------- COUNT(), SUM FUNCTION, Average function, min function(to find the minimum value in your dataset), max function   ------------------

-- COUNT()  let's count how many employees in our new_empolyee table we just created

SELECT COUNT(name)
FROM new_employee;

-- SUM FUNCTION -- Let's find the sum of the working_hours in our new_employee dataset 

SELECT SUM(working_hours)
FROM new_employee;

-- AVERAGE function(AVG) -- let's find teh average of working hours or average salary you pay your employees
SELECT AVG(working_hours)
FROM new_employee;

SELECT COUNT(name) AS count,
		MIN(working_hours) AS minimum_hours,
        MAX(working_hours) AS maximum_hours,
        AVG(working_hours) AS average_hours
FROM new_employee;

-- COUNT FUNCTION in detail

-- COUNT with WHERE

SELECT * FROM new_employee
WHERE working_hours > 10;

SELECT COUNT(*)		-- this says the count function should count any working hours greater than 10
FROM new_employee
WHERE working_hours > 10;

-- COUNT WITH DISTINCT-------

SELECT COUNT(DISTINCT occupation) 								-- let's say we want to select only the distinct or unique occupations in new_employee example there two people that have the Engineer occupation but we want count to don't give us duplicate values	
FROM new_employee;

-- HAVING FUNCTION--------
USE store;

SELECT first_name, last_name, points, phone 			-- we want to pick customers greater than  1000 from customers table in store database
FROM customers 
HAVING points >1000;

-- LENGTH FUNCTION and CHAR_LENGTH(), CHARACTER_LENGTH() -------------all these produce same result
USE sql_hr;

SELECT first_name, LENGTH(first_name) AS length_of_name
FROM employees;

USE sql_hr;

SELECT first_name, 
	LENGTH(first_name),
	CHAR_LENGTH(first_name),
    CHARACTER_LENGTH(first_name)
FROM employees;


-- CONCAT() 		--- concat function is used to put two items or data points
USE sql_hr;

SELECT CONCAT(first_name,'  ', last_name, ':  ', salary)
FROM employees;

-- FROMAT FUNCTION
SELECT salary, FORMAT(salary,1)	AS formatted	-- format takes two arguements first the key name you want to format secondly how many decimal places you want to format it to
FROM employees;

-- INSERT FUNCTION
SELECT INSERT('abcEGF', 4,3, 'def');


SELECT job_title, INSERT(job_title, 9, 9, 'General')		-- the first 9 , takes one more space after u can't Account, then the other start counting
FROM employees 
WHERE employee_id = 33391;

-- LOCATE FUNCTION
SELECT employee_id, job_title, LOCATE('executive', job_title)  	-- this locates all the executive found in the job_title row and outputs the index the first letter is found
FROM employees;

SELECT employee_id,
	job_title,
    INSERT(job_title, 8, 9, 'Manager')
FROM employees
WHERE employee_id = 80529;

-- UCASE (UPPER CASE FUNCTION) and LCASE(LOWER CASE FUNCTION)

SELECT job_title,
		first_name,
        last_name,
        LCASE(job_title),
		UCASE(first_name)
FROM employees;

-- ----------------------------STORED PROCEDURE---------------------
 -- This means you can write some procedures or steps you want the query(request or asking for a data) to follow and you can store it(just like saying wrinting an algorithm you want a query)
USE store;

CREATE PROCEDURE test()

SELECT *
FROM orders
WHERE order_date > '2018-01-01'	;	-- select orders after 2018 that's why we use '>'

CALL test();

-- -------------------STORED PROCEDURE WITH SINGLE arguement or PARAMETER---------------------

USE sql_hr;

CREATE PROCEDURE test1(office_id INT)		-- we used test1 here instead of test cause test is already used above

SELECT office_id,
		first_name,
        last_name,
        job_title,
        salary
FROM employees;

CALL test1(1);			-- here we're calling all those having office_id 1 in the employees table
CALL test1(2);

-- -------------CREATE STORED PROCEDURES WITH MULTIPLE PARAMETERS OR arguemnets

CREATE PROCEDURE test2(id INT, sal DECIMAL)		-- this arguement in short form must not be the one in your database table like employees table,the more parameters you add here the more arguemnts you add in CALL tets2 below

SELECT office_id,
		first_name,
        last_name,
        job_title,
        salary
FROM employees
WHERE office_id = id AND salary > sal; 

CALL test2(1, 1000); 		-- this displays all those in empolyees table thier office_id is 1 and their salary is greater than 1000
CALL test2(1, 65000);		-- you can alter this by refreshing schema and look for the Stored procedure in sql_hr database, right click it and change or edit what ever data you want to change and apply and CAAL test2 again  

-- ------------------------DROP PROCEDURE--------------  drop here means to permanently remove something either table or whatever from the sql database another for it is delete
DROP PROCEDURE test; 		-- we just delete the previous procedure test we created and if you go back and run it , it will say it does not exist

-- ---------------------BEFORE INSERT TRIGGER------------------------
USE store;

CREATE TRIGGER new_price
BEFORE INSERT
ON products
FOR EACH ROW

SET NEW.unit_price = NEW.unit_price - NEW.unit_price * 0.1; 			-- the new unit price will subtract the 10% of the old

INSERT INTO products
VALUES (11, 'BOOKS', 30, 50.5);		-- ALL KEY VALUES represented in prroducts table 

SELECT * FROM products;

-- DROP TRIGGER -----------------------
DROP TRIGGER new_price;


-- -----------------TRANSACTIONS ---------------------------
-- Transactions is sequence of sql queries that you want to execute all of them at once , before you execute you handle all of them as a unit

USE sql_hr;

CREATE TABLE Accounts(
					id INT,
                    AccountName VARCHAR(10),
                    AccountBalance DECIMAL(6, 3) -- the first number 6 is how many digits you want the number to have. in this case if the number you insert is 3 digits it add 3 zeros to it to make it 6 , then the second number is to add decimal point after the 3 digit  
                    
					);

DROP TABLE Accounts;                    
INSERT INTO Accounts
VALUES (1, 'John', 300),			-- let's say we want to transfer $100 from john's account to nancy's account below see how's is done below the line of START TRANSACTION 
		(2, 'Nancy', 800);
        
SELECT * FROM Accounts;

START TRANSACTION;
		UPDATE Accounts 
			SET AccountBalance = AccountBalance - 100 		-- transferring $100 from John's Account by using he's id number below
            WHERE id = 1;									-- id = 1 here is Jojn's Account we're transferring from
		UPDATE Accounts
			SET AccountBalance = AccountBalance + 100		 -- Adding $100 to Nancy's Account by using her id umber id 2
			WHERE id = 2;										-- id 2 is Nancy's Account 
			COMMIT;										

-- ROLLBACK TRANSACTIONS -------- i.e reversing the transaction made cause it was wrong

START TRANSACTION;
		UPDATE Accounts 
			SET AccountBalance = AccountBalance - 100 		
            WHERE id = 1;									
		UPDATE Accounts
			SET AccountBalance = AccountBalance + 100		 
			WHERE id = 3;					-- wrong id so it can't get to Nancy'account so to fix this we use what we call he Roll back					
			COMMIT;							-- cause of this COMMIT it's permanent and can't ROLLBACK probably this SQL version is not working 

SELECT * FROM Accounts; 

-- Rollback

START TRANSACTION;
		UPDATE Accounts 
			SET AccountBalance = AccountBalance - 100 		
            WHERE id = 1;									
		UPDATE Accounts
			SET AccountBalance = AccountBalance + 100		 
			WHERE id = 3;
            
		ROLLBACK;				-- This here reverses the money from the wrong Account(the wrong id ) to John's Account
SELECT * FROM Accounts; 

-- SAVE POINT---------------------- Probably we don't want to roll it back but want to continue executing, that's where SAVEPOINT comes in

INSERT INTO Accounts
VALUES (3, 'George', 0);

SELECT * FROM Accounts;

START TRANSACTION;
		UPDATE Accounts 
			SET AccountBalance = AccountBalance - 100 		
            WHERE id = 1;
		SAVEPOINT save_1;						-- This acts as if we want mistakenly send to the wrong account(like wrong id number= 5 below) from John's Account above, instead of it to reverse to John's account it got into the next person account (id 3 that's George account) this is what called SAVEPOINT is(which means continue executing  to another's person account in the table and don't stop or break even if the wrong id or account is inputted). . That's why we have the keyword savepoint 
		UPDATE Accounts
			SET AccountBalance = AccountBalance + 100		 
			WHERE id = 5;
		ROLLBACK TO save_1;
		UPDATE Accounts
			SET AccountBalance = AccountBalance + 100		 
			WHERE id = 3;
		COMMIT;

