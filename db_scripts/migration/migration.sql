-- View that shows the complete order details with customer and product information
CREATE VIEW vw_OrderDetails AS
SELECT 
    o.OrderID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    o.OrderDate,
    p.ProductName,
    oi.Quantity,
    oi.UnitPrice,
    (oi.Quantity * oi.UnitPrice) AS TotalItemPrice,
    o.Status
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN OrderItems oi ON o.OrderID = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID;
GO

-- Stored procedure to process a new order and update product stock
CREATE PROCEDURE sp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @UnitPrice DECIMAL(10,2);
    DECLARE @Stock INT;
    DECLARE @OrderID INT;

    -- Get product info
    SELECT @UnitPrice = Price, @Stock = StockQuantity FROM Products WHERE ProductID = @ProductID;

    -- Check if we have enough stock
    IF @Stock < @Quantity
    BEGIN
        RAISERROR('Not enough stock available', 16, 1);
        RETURN;
    END

    BEGIN TRANSACTION;
        -- Create the order
        INSERT INTO Orders (CustomerID, TotalAmount, Status)
        VALUES (@CustomerID, @UnitPrice * @Quantity, 'Pending');

        SET @OrderID = SCOPE_IDENTITY();

        -- Add order item
        INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
        VALUES (@OrderID, @ProductID, @Quantity, @UnitPrice);

        -- Update stock
        UPDATE Products SET StockQuantity = StockQuantity - @Quantity WHERE ProductID = @ProductID;

    COMMIT TRANSACTION;
END;
GO

