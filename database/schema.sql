-- Pastry Shop Inventory and Transaction Management System
-- Oracle Database schema

CREATE TABLE User_Management (
  User_ID NUMBER(5) PRIMARY KEY,
  Username VARCHAR2(30) UNIQUE NOT NULL,
  Password VARCHAR2(100) NOT NULL, -- Encrypted (hashed)
  Full_Name VARCHAR2(50) NOT NULL,
  Role VARCHAR2(20) NOT NULL CHECK (Role IN ('Admin','Cashier','Inventory Staff','Manager')),
  Date_Created DATE DEFAULT SYSDATE NOT NULL,
  Status VARCHAR2(10) NOT NULL CHECK (Status IN ('Active','Inactive'))
);

CREATE TABLE Product (
  Product_ID NUMBER(6) PRIMARY KEY,
  Product_Name VARCHAR2(50) NOT NULL,
  Category VARCHAR2(30) NOT NULL,
  Price NUMBER(10,2) NOT NULL CHECK (Price > 0),
  Stock_Quantity NUMBER(6) NOT NULL CHECK (Stock_Quantity >= 0),
  Unit VARCHAR2(15) NOT NULL,
  Date_Added DATE DEFAULT SYSDATE NOT NULL,
     Status VARCHAR2(10) NOT NULL CHECK (Status IN ('Available','Not Available'))
);

CREATE TABLE Supplier (
  Supplier_ID NUMBER(5) PRIMARY KEY,
  Supplier_Name VARCHAR2(50) NOT NULL,
  Contact_No VARCHAR2(20),
  Email VARCHAR2(50),
  Address VARCHAR2(100)
);

CREATE TABLE Ingredients (
  Ingredient_ID NUMBER(6) PRIMARY KEY,
  Supplier_ID NUMBER(5) NOT NULL,
  Ingredient_Name VARCHAR2(50) NOT NULL,
  Current_Stock NUMBER(5) NOT NULL CHECK (Current_Stock >= 0),
  Stock_Status VARCHAR2(20) NOT NULL,
  Expiry_Date DATE DEFAULT SYSDATE NOT NULL,
  Last_Updated DATE NOT NULL,
  CONSTRAINT fk_ingredients_supplier FOREIGN KEY (Supplier_ID) REFERENCES Supplier(Supplier_ID)
);

CREATE TABLE Product_Ingredient (
  ProductIngredient_ID NUMBER(7) PRIMARY KEY,
  Product_ID NUMBER(6) NOT NULL,
  Ingredient_ID NUMBER(6) NOT NULL,
  Quantity_Required NUMBER(10,2) NOT NULL CHECK (Quantity_Required > 0),
  Unit VARCHAR2(15) NOT NULL,
  CONSTRAINT fk_pi_product FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID),
  CONSTRAINT fk_pi_ingredient FOREIGN KEY (Ingredient_ID) REFERENCES Ingredients(Ingredient_ID)
);

CREATE TABLE Sales (
  Sales_ID NUMBER(7) PRIMARY KEY,
  User_ID NUMBER(5) NOT NULL,
  Date_Sold DATE DEFAULT SYSDATE NOT NULL,
  Total_Amount NUMBER(10,2) NOT NULL CHECK (Total_Amount >= 0),
  Payment_Method VARCHAR2(20) NOT NULL CHECK (Payment_Method IN ('Cash','Card','GCash')),
  Customer_Name VARCHAR2(50),
  Discount NUMBER(5,2) CHECK (Discount >= 0),
  Status VARCHAR2(15) NOT NULL CHECK (Status IN ('Completed','Returned')),
  CONSTRAINT fk_sales_user FOREIGN KEY (User_ID) REFERENCES User_Management(User_ID)
);

CREATE TABLE Sales_Detail (
  SalesDetail_ID NUMBER(7) PRIMARY KEY,
  Sales_ID NUMBER(7) NOT NULL,
  Product_ID NUMBER(6) NOT NULL,
  Quantity NUMBER(6) NOT NULL CHECK (Quantity > 0),
  Subtotal NUMBER(10,2) NOT NULL CHECK (Subtotal >= 0),
  CONSTRAINT fk_sdetail_sales FOREIGN KEY (Sales_ID) REFERENCES Sales(Sales_ID),
  CONSTRAINT fk_sdetail_product FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

CREATE TABLE Orders_Management (
  Order_ID NUMBER(7) PRIMARY KEY,
  Customer_Name VARCHAR2(50) NOT NULL,
  Order_Date DATE DEFAULT SYSDATE NOT NULL,
     Delivery_Date DATE,
  Status VARCHAR2(15) NOT NULL CHECK (Status IN ('Pending','Completed','Cancelled')),
  Remarks VARCHAR2(100)
);

CREATE TABLE Financial_Transactions (
  Transaction_ID NUMBER(7) PRIMARY KEY,
  User_ID NUMBER(5) NOT NULL,
  Transaction_Date DATE DEFAULT SYSDATE NOT NULL,
  Type VARCHAR2(20) NOT NULL CHECK (Type IN ('Income','Expense')),
  Description VARCHAR2(100) NOT NULL,
  Amount NUMBER(10,2) NOT NULL CHECK (Amount >= 0),
  Recorded_By NUMBER(5) NOT NULL,
  CONSTRAINT fk_financial_user FOREIGN KEY (Recorded_By) REFERENCES User_Management(User_ID)
);

CREATE TABLE Audit_Log (
  Log_ID NUMBER(7) PRIMARY KEY,
  User_ID NUMBER(5) NOT NULL,
  Action VARCHAR2(100) NOT NULL,
  Action_Timestamp DATE DEFAULT SYSDATE NOT NULL,
  Module VARCHAR2(50) NOT NULL,
  CONSTRAINT fk_audit_user FOREIGN KEY (User_ID) REFERENCES User_Management(User_ID)
);

CREATE TABLE Orders_management_items (
  Order_ID NUMBER(7) NOT NULL,
  Product_ID NUMBER(6) NOT NULL,
  Quantity NUMBER(6) NOT NULL CHECK (Quantity > 0),
      CONSTRAINT pk_order_items PRIMARY KEY (Order_ID, Product_ID),
