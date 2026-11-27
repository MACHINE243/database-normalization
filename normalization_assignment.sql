# DATABASE NORMALIZATION ASSIGNMENT

**Student Name:** ______________________

**Course:** Database Management Systems

## QUESTION 1: ACHIEVING FIRST NORMAL FORM (1NF)

### Step 1: Create the normalized table

```sql
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    PRIMARY KEY (OrderID, Product)
);
```

### Step 2: Insert normalized records

```sql
INSERT INTO ProductDetail_1NF
(OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');
```

### Step 3: Display records

```sql
SELECT * FROM ProductDetail_1NF;
```

**Explanation:** Each row contains only one product per order. This satisfies First Normal Form (1NF).

---

## QUESTION 2: ACHIEVING SECOND NORMAL FORM (2NF)

### Step 1: Identify the partial dependency

The original composite primary key is:

`(OrderID, Product)`

Partial dependency:

`OrderID → CustomerName`

CustomerName depends only on OrderID, not on the entire composite key.

### Step 2: Create the Orders table

```sql
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);
```

### Step 3: Create the OrderItems table

```sql
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
);
```

### Step 4: Insert records into Orders

```sql
INSERT INTO Orders (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');
```

### Step 5: Insert records into OrderItems

```sql
INSERT INTO OrderItems
(OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);
```

### Step 6: Display normalized records

```sql
SELECT * FROM Orders;

SELECT * FROM OrderItems;
```

### Step 7: Combine both tables

```sql
SELECT
    Orders.OrderID,
    Orders.CustomerName,
    OrderItems.Product,
    OrderItems.Quantity
FROM Orders
INNER JOIN OrderItems
ON Orders.OrderID = OrderItems.OrderID;
```

## CONCLUSION

First Normal Form removes multiple values from a single column. Second Normal Form removes partial dependencies by separating customer order information from product order details.

Primary keys and foreign keys help maintain database integrity.
