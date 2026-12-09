-- Let's continue working with Northwind.

-- 1. Add a new supplier.
INSERT INTO Suppliers (CompanyName)
VALUES ('DHGate1');

SELECT LAST_INSERT_ID();

-- 2. Add a new product provided by that supplier
DESCRIBE Products;
INSERT INTO Products (ProductName, UnitPrice, SupplierID)
VALUES ('Sheep Slippers3', 1, 31);

SELECT LAST_INSERT_ID();

-- 3. List all products and their suppliers.
SELECT ProductID, ProductName, UnitPrice, suppliers.CompanyName, products.SupplierID
FROM products
JOIN Suppliers
    ON products.SupplierID = Suppliers.SupplierID;
-- WHERE ProductID = 80;

-- 4. Raise the price of your new product by 15%.
UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 80;

-- 5. List the products and prices of all products from that supplier.
SELECT ProductID, ProductName, UnitPrice, suppliers.CompanyName, products.SupplierID
FROM products
JOIN Suppliers
    ON products.SupplierID = Suppliers.SupplierID
WHERE products.SupplierID = 31;

-- 6. Delete the new product.
START TRANSACTION;

DELETE FROM products
WHERE ProductID = 80;

SELECT * FROM products WHERE ProductID = 80;

COMMIT;
-- 7. Delete the new supplier.

-- 8. List all products.
SELECT *
FROM Products;

-- 9. List all suppliers
SELECT *
FROM Suppliers;