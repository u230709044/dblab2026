use company;
#1) Shows the customer locations.
create view view_costumer_locations as 
select CustomerName, Country from Customers;
select * from view_costumer_locations;

#2) Total quantity ordered for each product.
create view view_costumer_locations as 
select P.ProductName,
sum (OD.Quantity) as TotalQuantity
from orderdetails OD
join products P on OD.ProductID = P.ProductID
group by P.ProductName;

select * from view_product_sales
where TotalQuantity < 159;
#3) Countries With the Most Customers.
create view view_costumer_country_count as
select
	Country,
    count(*) as TotalCustomers
from Customers
group by Country
order by TotalCustomers desc;    


select * from view_costumer_country_count;

#4) Orders with Shipper Information.
create view view_order_shipper as

select 
	O.OrderID,
    O.OrderDate,
    C.CustomerName,
    S.ShipperName
from Orders O 
join Customers C on O.CustomerId = C.CustomerId
join Shipper S on O.ShipperId = S.ShipperId;  

select ShipperName, count(*) as OrderCount
from view_order_shipper
group by ShipperName
order by OrderCount desc;

select * from view_order_shipper;


