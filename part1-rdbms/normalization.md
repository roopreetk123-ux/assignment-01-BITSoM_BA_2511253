## Anomaly Analysis

### Insert Anomaly

In this dataset, we cannot add a new product or customer unless there is an order linked to it. For example, if the company wants to add a new product like "Printer", it is not possible to store it without also adding order details such as order_id and customer_id. This makes data entry inconvenient and sometimes forces us to add incomplete or unnecessary data.

### Update Anomaly

There is a lot of repeated data in the table. For example, the customer "Priya Sharma" (C002) appears in multiple rows. If her email or city changes, we would need to update it in every row where she appears. The same issue happens with sales representatives like "Anita Desai", whose details are repeated in multiple records. This increases the chances of mistakes and inconsistent data if all rows are not updated properly.

### Delete Anomaly

If we delete a single row, we might lose important information. For example, if the order "ORD1132" is deleted and it is the only record of customer "Amit Verma" (C003), then all information about that customer will be lost. This is a problem because customer data should not depend on just one order.

---

## Normalization Justification

At first, keeping everything in one table may look simple and easy to manage. However, in practice, it creates many problems. In this dataset, we can clearly see that customer, product, and sales representative details are repeated many times. This repetition not only wastes space but also makes the data harder to maintain.

For example, if a customer updates their email address, we need to change it in multiple rows, which is time-consuming and error-prone. Similarly, deleting an order could accidentally remove important information about a customer or product. These issues show that a single-table design is not reliable for real-world use.

By normalizing the data into separate tables like customers, products, orders, and sales representatives, we can avoid these problems. Each type of data is stored only once, which improves accuracy and makes updates easier. It also allows us to add or remove data without affecting other parts of the database.

In conclusion, normalization is not over-engineering. It is an important step to ensure data consistency, reduce redundancy, and make the database more efficient and scalable.
