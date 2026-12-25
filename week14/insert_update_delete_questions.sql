-- INSERT

-- Q1. Insert a new category called 'Electronics'.
insert into categories (CategoryName, Description)
values ('Electronics','Electronik Devices');
select * from Categories;

-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
insert into suppliers(supplierID, supplierName,
 ContactName, Adress, City, PostalCode, Country, Phone)
 values(31, 'Tech Supplies', "null","null",
 "null","null", "Germany","null");
 select * from suppliers where supplierID= 31;

-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
insert into Orders(OrderID, CustomerID, EmployeeID,
OrderDate, ShipperID)
values(10445,
     (select CustomerID from customers Where CustomerName='Alfreds Futterkiste'),
     1, CURDATE(), 3);
     
 select * from orders where OrderID = 10445;     

-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
UPDATE customers
set Country = 'Sweden' , City ='Stockholm'
where CustomerName = 'Around the Horn'and CustomerID = 4;
select customerID, CustomerName, City, Country
from customers where CustomerID = 4

-- Q5. Increase the price of all products in the Dairy Products category by 100%.
update products
set Price = Price * 2
where CAtegoryID = 
	(select CategoryID from Categories where CAtegoryName='Dairy Products');
    
select ProductId,ProductName, Price from Products  where CategoryID =4;   


-- DELETE

-- Q6. Delete the category 'Electronics'.
set sql_safe_updates =0;
delete from categories
where CategoryName = 'Electronics'

-- Q7. Delete orders for CustomerID = 69.
select CustomerID, CustomerName,City,Country
from Customers where CustomerID =69;
select o.OrderID, o.OrderDate, COUNT(od.OrderDetailID) as DetailRows
from orders o
join OrderDetails od on od.OrderID= o.OrderID
where o.CustomerID = 69
group by o.OrderID , o.OrderDate;

delete od from OrderDetails od 
join orders o on od.OrderID = o . OrderID
where o.CustomerID

delete from Orders where CustomerID =69;
delete from customers where CustomerID= 69 ;


