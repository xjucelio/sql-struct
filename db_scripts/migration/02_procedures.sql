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