SELECT * FROM products;
SELECT * FROM suppliers;

-- 1. Add a new supplier.
INSERT INTO suppliers (CompanyName, ContactName, City, Country)
VALUES ("Tai's Pantry", "Tai", "NYC", "America");

-- check it worked
SELECT * FROM suppliers WHERE CompanyName = "Tai's Pantry";

-- 2. Add a new product provided by that supplier
-- ID: 30-32
SELECT * FROM categories;
INSERT INTO products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES ('Mojo Jojo', 30, 1, "24 - 12 oz bottles", 19.5000, 30, 1000, 0, 0 );

-- check it worked
-- ProductID: 78
SELECT * FROM products WHERE ProductName = "Mojo Jojo";

-- 3. List all products and their suppliers.
-- join
SELECT Products.ProductName, Suppliers.CompanyName
From Products Join Suppliers
                   ON Products.SupplierID = Suppliers.SupplierID;

-- 4. Raise the price of your new product by 15%.
-- check current price of product
SELECT ProductName, UnitPrice From Products WHERE ProductID = 78;
-- Update price
UPDATE Products SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;
-- check it worked
SELECT ProductName, UnitPrice From Products WHERE ProductID = 78;

-- 5. List the products and prices of all products from that supplier.
SELECT Products.ProductName, Suppliers.CompanyName, Products.UnitPrice
From Products Join Suppliers
                   ON Products.SupplierID = Suppliers.SupplierID
WHERE Suppliers.CompanyName = "Tai's Pantry";

-- 6. Delete the new product.
DELETE FROM products WHERE ProductID = 78;
-- CHECK
SELECT * From Products WHERE ProductID = 78;
-- RIP Mojo Jojo

-- 7. Delete the new supplier.
DELETE FROM suppliers WHERE SupplierID = 30;
-- CHECK
SELECT * From Suppliers WHERE SupplierID = 30;
-- NOT THE PANTRY

-- 8. List all products.
SELECT * FROM products;

-- 9. List all suppliers.
SELECT * FROM suppliers;