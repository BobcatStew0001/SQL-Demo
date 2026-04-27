/* joins: select all the computers from the products table:
using the products table and the categories table, return the product name and the category name */
select products.name, categories.name from products join categories on products.categoryID = categories.CategoryID where categories.name = 'Computers'; 
select products.name, products.price, reviews.rating from products join reviews on products.productID = reviews.productID where reviews.rating = 5;  
/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */
SELECT employees.EmployeeID, sum(sales.quantity) AS total_sold from employees join sales on employees.employeeID = sales.employeeID group by employees.employeeID order by total_sold DESC Limit 1;
/* joins: find the name of the department, and the name of the category for Appliances and Games */
SELECT departments.name, categories.name from departments join categories on departments.departmentID = categories.departmentID where categories.name = 'appliance' or categories.name = 'games'; 
/* joins: find the product name, total # sold, and total price sold,
 for Eagles: Hotel California --You may need to use SUM()  Priceperunit quantity */
 SELECT products.name, sum(sales.quantity) as total_sold, sum(sales.priceperunit) as total_sales from products join sales on products.productID = sales.productID where products.name = 'Eagles: Hotel California'; 
/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */
SELECT products.name, reviews.reviewer, reviews.rating, reviews.comment from products join reviews on products.productID = reviews.productID WHERE products.name = 'visio TV' order by reviews.rating asc limit 1;

-- ------------------------------------------ Extra - May be difficult
/* Your goal is to write a query that serves as an employee sales report.
This query should return:
-  the employeeID
-  the employee's first and last name
-  the name of each product
-  and how many of that product they sold */
SELECT employees.employeeID, employees.firstname, employees.lastname, products.name, sales.quantity from employees join sales on sales.employeeID = employees.employeeID join products on products.productID = sales.productID order by employees.employeeID