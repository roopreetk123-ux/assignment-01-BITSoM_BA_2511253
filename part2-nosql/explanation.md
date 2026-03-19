## NoSQL Database Explanation

In this part, we used MongoDB, which is a NoSQL database. Unlike traditional SQL databases that use tables and rows, MongoDB stores data in the form of documents (similar to JSON). This makes it easier to work with data that has a more flexible structure.

In our case, each order is stored as a single document. It includes all related information like customer details, sales representative, and product items in one place. This method is called denormalization. It helps reduce the need for joins and makes data retrieval faster and simpler.

One of the biggest advantages of NoSQL databases is flexibility. For example, if we want to add new fields like discount or delivery status, we can do it easily without changing the whole database structure. This is very useful in real-life situations where requirements often change.

Compared to SQL databases, NoSQL is better for handling large amounts of data and applications that need high performance. SQL databases are more structured and follow strict rules, while NoSQL databases are more flexible and scalable.

However, NoSQL also has some drawbacks. Since data is stored together, it can lead to duplication. Also, maintaining consistency can sometimes be more difficult compared to relational databases.

Overall, MongoDB is a good choice when we need flexibility, speed, and the ability to handle complex data. In this assignment, it helped us keep all order-related information in one document, which made the design simpler and easier to understand.
