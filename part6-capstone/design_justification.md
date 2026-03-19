## Storage Systems

For patient readmission prediction, a structured database such as a relational database or data warehouse is used to store historical treatment data. For natural language queries, a vector database is used to store embeddings of patient records, enabling semantic search. Reporting is handled using a data warehouse optimized for OLAP queries. Real-time ICU data is stored using a streaming system combined with a time-series database.

## OLTP vs OLAP Boundary

The OLTP system handles real-time patient data entry, transactions, and updates in hospital systems. The OLAP system begins where data is aggregated and processed for analytics, reporting, and AI model training. Data is periodically moved from OLTP systems to analytical storage.

## Trade-offs

One significant trade-off is system complexity. Integrating multiple storage systems such as vector databases, data warehouses, and streaming systems increases operational overhead. To mitigate this, managed cloud services and automation tools can be used to reduce maintenance and simplify integration.