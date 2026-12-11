-- 1. Create a procedure that displays the maximum ordered quantity in the Orders table. 
CREATE PROCEDURE GetMaxOrderQuantity()
BEGIN
  SELECT MAX(Quantity) AS MaxQuantity 
  FROM Orders;
END;

CALL GetMaxOrderQuantity();


-- 2. Create a prepared statement called GetOrderDetail. 
  --The prepared statement should accept one input argument, the CustomerID value, from a variable. 
  --The statement should return the order id, the quantity and the order cost from the Orders table. 
  --Once you create the prepared statement, you can create a variable called id and assign it value of 1. 
PREPARE GetOrderDetail
FROM 'SELECT OrderID, Quantity, TotalCost FROM Orders WHERE OrdersCustomerID = ?';
SET @id = 1;
EXECUTE GetOrderDetail USING @id;


-- 3. Create a stored procedure called CancelOrder. This stored procedure should delete an order record based on the user input of the order ID.
CREATE PROCEDURE CancelOrder(IN orderId INT)
BEGIN
  DELETE FROM Orders WHERE OrderID = orderId;
END;

CALL CancelOrder(1);