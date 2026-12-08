-- What is the name of the table that holds the items Northwind sells?
SELECT productname From products;


-- Write a query to list the product id, product name, and unit price of every
-- product.
SELECT ProductID, ProductName, UnitPrice from products;

-- Write a query to list the product id, product name, and unit price of every
-- product. Except this time, sort them in ascending order by price.
SELECT  ProductID, ProductName, UnitPrice 
from products
Order BY UnitPrice asc ;

-- What are the products that we carry where the unit price is $7.50 or less?
SELECT productname, UnitPrice
from products
Where UnitPrice <= 7.50;

/* What are the products that we carry where we have at least 100 units on hand?
Order them in descending order by price.*/
SELECT productname, unitsinstock, unitprice
from products
where unitsinstock >= 100
order by unitprice desc;

/* What are the products that we carry where we have at least 100 units on hand?
Order them in descending order by price. If two or more have the same price, list
those in ascending order by product name. */ -- come back too
SELECT productname, unitsinstock, unitprice
from products
where unitsinstock >= 100
order by unitprice desc;

/* What are the products that we carry where we have no units on hand, but 1 or
more units of them on backorder? Order them by product name. */
Select productname, unitsinstock, unitsonorder
from products
where unitsinstock = 0 and unitsonorder > 1
ORDER BY productname;

/* What is the name of the table that holds the types (categories) of the items
Northwind sells? */
Select categoryid, categoryname, Description
from categories; 

/* Write a query that lists all of the columns and all the rows of the categories table.
What is the category id of seafood? */

select * 
from categories 
WHERE categoryname like "Seafood";

/* Examine the Products table. How does it identify the type (category) of each item
sold? Write a query to list all of the seafood items we carry.*/

select categoryid, unitsonorder, productname
 from products 
 where unitsonorder > 0 and categoryid = 8;

--  What are the first and last names of all of the Northwind employees?

select employeeid, firstname, lastname
from employees;

-- What employees have "manager" in their titles?

select employeeid, firstname, lastname, title
from employees
where title like "%manager%";

-- List the distinct job titles in employees?

select DISTINCT title
from employees;

-- What employees have a salary that is between $2000 and $2500?

select employeeid, firstname, lastname, salary
from employees
where salary BETWEEN 2000 and 2500
order by salary desc;

--  List all the information about all of Northwind's suppliers.

select * 
from suppliers;

/*  Examine the Products table. How do you know what supplier supplies each
product? Write a query to list all the items that "Tokyo Traders" supplies to
Northwind */

Select supplierid, companyname, contactname
from suppliers;

SELECT supplierid, productname
from products;

SELECT supplierid, companyname, contactname
from suppliers
where companyname like "Tokyo Traders";




 


