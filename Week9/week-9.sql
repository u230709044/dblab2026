use company;
DELIMITER $$
CREATE PROCEDURE SelectCustomerByCountry(IN c VARCHAR(45))
BEGIN
 SELECT * FROM Customers 
 WHERE Country = c;
END $$ 
DELIMITER ;

SET @Country = "Spain";
SELECT @Country;
CALL SelectCostumerByCountry(@country);
SELECT @country;

DELIMITER $$
CREATE PROCEDURE GetOrderByShipper(IN shipper VARCHAR(45), OUT count INT )
BEGIN 
  SELECT COUNT(OrderID) INTO count 
  FROM Orders
  JOIN Shippers ON Orders.ShipperID = Shipper.ShipperID
  where ShipperName = shipper ;
END $$
DELIMITER ;
  
  select ShipperName from Shippers;
  SET @order_cnt = 0;
  SELECT @order_cnt;
  CALL GetOrderCountByShipper("United Package",@order_cnt);
  SELECT @order_cnt;
  
  
  
  DELIMITER $$
  CREATE PROCEDURE GetCustomerSalesOut(
          IN inCustomerID INT,
          OUT outName VARCHAR(255),
          OUT outSales FLOAT)
  BEGIN 
    select CustomerName into outName 
    FROM Customers 
    WHERE CustomerID = inCustomerID;
    
    
    SELECT IFNULL(SUM(p.Price * od.Quantity),0) INTO outSales
    FROM Orders o 
    JOIN OrderDetails od ON o.orderID = od.OrderID
    JOIN Products p ON p.ProductID = od.ProductID
    WHERE o.CustomerID = inCustomerID;
  END $$
  DELIMITER ;
  
  CALL GetCustomerSalesOut(5,@name,@sales); SELECT @name,@sales;
          

  
  
  
  
  
  
  
 