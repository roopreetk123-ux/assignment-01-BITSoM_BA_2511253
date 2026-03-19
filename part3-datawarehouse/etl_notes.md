## ETL Process Explanation (Extract, Transform, Load)

In this part of the assignment, we use the ETL process to move data from a normal database into a data warehouse. ETL stands for Extract, Transform, and Load.

### 1. Extract

In this step, data is collected from different sources such as databases, files, or applications. In our case, the data comes from the operational database (orders, products, etc.).

### 2. Transform

After extracting the data, it is cleaned and converted into a suitable format. This step may include:

* Removing duplicate data
* Fixing errors or missing values
* Converting data types
* Organizing data into dimensions and fact tables

For this assignment, we transformed the data into a **star schema** format with fact and dimension tables.

### 3. Load

In the final step, the transformed data is loaded into the data warehouse. This allows faster querying and better analysis. The data is stored in fact and dimension tables, making it easy to generate reports.

### Why ETL is Important

ETL helps in preparing clean and organized data for analysis. It improves data quality and ensures that the data warehouse contains accurate and consistent information.

### Conclusion

The ETL process is an important part of data warehousing. It helps convert raw data into meaningful information that can be used for decision-making. In this assignment, ETL helped us structure the data properly into a star schema for better analysis.
