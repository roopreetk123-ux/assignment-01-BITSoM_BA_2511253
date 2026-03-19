## Vector DB Use Case

A traditional keyword-based database search would not be sufficient for searching large 500-page contracts using natural language queries. Keyword search relies on exact word matches, which means it may fail when the wording in the query differs from the wording in the document. For example, if a lawyer searches for "termination clauses," but the document uses phrases like "contract ending conditions," a keyword search may miss relevant sections.

In contrast, a vector database enables semantic search by understanding the meaning of the text rather than just matching keywords. It works by converting both the contract text and the user query into numerical vector embeddings. These embeddings capture the context and meaning of the text, allowing the system to find similar content even if the exact words differ.

In this system, the contracts would be split into smaller chunks, and each chunk would be stored as a vector in the database. When a lawyer asks a question in plain English, the query is also converted into a vector and compared with stored vectors to find the most relevant sections.

This approach significantly improves accuracy, saves time, and allows lawyers to retrieve precise information from large documents efficiently. Therefore, a vector database plays a crucial role in enabling intelligent and context-aware search functionality.