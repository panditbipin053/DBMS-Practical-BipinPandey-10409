# Q4.2 Normalization

## Anomalies
- **Insertion:** a new product cannot be added until it is ordered.
- **Deletion:** deleting the only order of a customer loses the customer.
- **Update:** changing a city means editing many rows.

## Dependencies
Order_ID → Order_Date, Customer_ID; Customer_ID → Customer_Name, Customer_City; Product_ID → Product_Name, Unit_Price; (Order_ID, Product_ID) → Quantity

Candidate key: (Order_ID, Product_ID). Unit price is assumed to be fixed per product.

## Steps
- **1NF:** all values are atomic, one row per order and product.
- **2NF:** remove partial dependencies: Order(Order_ID, Order_Date, Customer_ID, Customer_Name, Customer_City), Product(Product_ID, Product_Name, Unit_Price), Order_Item(Order_ID, Product_ID, Quantity).
- **3NF:** remove the transitive dependency: split Customer out of Order.
- **BCNF:** every determinant is a key, so no further split is needed.

The decomposition is lossless (each join is on the key of one table) and preserves all dependencies.
