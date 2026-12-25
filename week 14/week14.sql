-- INSERT

-- Q1. Insert a new category called 'Electronics'.
insert into categories (CategoryName, Description)
values ('Electronics',"Electronic Devices")

select* from categories



-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
insert into suppliers(SupplierID, SupplierName,ContactName, Address,City,PostalCode,Country,Phone)
values (31,'Tech Supplies',"null","null","null","null","Germany","null")

select* from suppliers
where SupplierID=31;



-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
insert into orders (OrderID,CustomerID,EmployeeID,OrderDate,ShipperID)
values (10445,(select CustomerID from customers where CustomerName="Alfreds Futterkiste"),1,curdate(),3);

select * from orders
where OrderID=10445;




-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
update customers 
set Country ='Sweden',City="Stockholm"
where CustomerName='Around the Horn' and CustomerID=4;

SELECT CustomerID,CustomerName,ContactName,Address, City,PostalCode,Country
from customers 
where CustomerID=4;




-- Q5. Increase the price of all products in the Dairy Products category by 100%.
update products
set Price=Price*2
where CategoryID= (select CategoryID from categories where CategoryName="Dairy Products");

select ProductID,ProductName,SupplierID,CategoryID,Unit,Price
from products
WHERE CategoryID=4;




-- DELETE

-- Q6. Delete the category 'Electronics'.
set SQL_SAFE_UPDATES=0;
delete from categories
where CategoryName='Electronics';

select* from categories





-- Q7. Delete orders for CustomerID = 69.
select CustomerID,CustomerName,ContactName,Address,City,PostalCode,Country
FROM CUSTOMERS
WHERE CustomerID=69;

select o.OrderID, o.OrderDate, count(od.OrderDetailID) as DetailRows
from orders o
join orderdetails od on od.OrderID=o.OrderID
where o.CustomerID=69
group by o.OrderID, o.OrderDate;



DELETE od from orderdetails od
join Orders o on od.OrderID=O.OrderID
where o.CustomerID=69;

DELETE from orders 
where CustomerID=69;

DELETE from customers
where CustomerID=69;


select CustomerID,CustomerName,ContactName,Address,City,PostalCode,Country
FROM CUSTOMERS
WHERE CustomerID=69;


