INSERT INTO Categories (CategoryName, Description) VALUES
('Electronics', 'Gadgets and electronic devices'),
('Books', 'Printed and electronic books'),
('Clothing', 'Apparel and accessories');
GO

INSERT INTO Products (CategoryID, ProductName, Price, StockQuantity) VALUES
(1, 'Smartphone', 699.99, 50),
(1, 'Laptop', 1200.00, 30),
(2, 'SQL for Beginners', 29.99, 100),
(3, 'T-Shirt', 19.99, 200);
GO

INSERT INTO Customers (FirstName, LastName, Email) VALUES
('John', 'Doe', 'john.doe@example.com'),
('Jane', 'Smith', 'jane.smith@example.com');
GO

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status) VALUES
(1, GETDATE(), 729.98, 'Completed'),
(2, GETDATE(), 19.99, 'Pending');
GO

INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice) VALUES
(1, 1, 1, 699.99),
(1, 3, 1, 29.99),
(2, 4, 1, 19.99);
GO

