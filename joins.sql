-- 1. List the product id, product name, unit price and category name of all products.
-- Order by category name and within that, by product name.
SELECT ProductID, ProductName, UnitPrice, CategoryName 
FROM northwind.products
JOIN northwind.categories
    ON products.CategoryID = categories.CategoryID
ORDER BY CategoryName, ProductName;

-- 2. List the product id, product name, unit price and supplier name of all products
-- that cost more than $75. Order by product name.
SELECT ProductID, ProductName, UnitPrice, suppliers.CompanyName
FROM products
JOIN Suppliers
    ON products.SupplierID = Suppliers.SupplierID
WHERE UnitPrice > 75
ORDER BY ProductName;

-- 3. List the product id, product name, unit price, category name, and supplier name
-- of every product. Order by product name.
SELECT ProductID, ProductName, UnitPrice, CategoryName, suppliers.CompanyName
FROM products
JOIN categories
    ON products.CategoryID = categories.CategoryID
JOIN suppliers
    ON products.SupplierID = suppliers.SupplierID
ORDER BY ProductName;

-- 5. List the order id, ship name, ship address, and shipping company name of every
-- order that shipped to Germany. 
-- (shipvia)
SELECT OrderID, ShipName, ShipAddress, ShipCountry, shippers.CompanyName
FROM Orders
JOIN Shippers
    ON Orders.ShipVia = Shippers.ShipperID
WHERE ShipCountry = "Germany";

-- 6. List the order id, order date, ship name, ship address of all orders that ordered
-- "Sasquatch Ale"
SELECT OrderID, OrderDate, ShipName, ShipAddress
FROM Orders
JOIN products
    ON Orders.ShipVia = Shippers.ShipperID
WHERE ShipCountry = "Sasquatch Ale";