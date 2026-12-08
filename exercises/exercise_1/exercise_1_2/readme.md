## 2. Theory questions

These study questions are good to get an overview of how SQL and relational databases work.

### a) What are the main categories of SQL commands?

The five main categories are:

DDL (Data Definition Language): Used to define and modify database structures. Examples include CREATE, ALTER, DROP and TRUNCATE.

DML (Data Manipulation Language): Used to manipulate data within tables. Examples include INSERT, UPDATE and DELETE.

DCL (Data Control Language): Used to manage permissions and access to data. Examples include GRANT and REVOKE.

TCL (Transaction Control Language): Used to manage database transactions. Examples include COMMIT, ROLLBACK and SAVEPOINT.

DQL (Data Query Language): Used to retrieve data from a database, primarily through SELECT.

Note that SELECT is sometimes classified as part of DML rather than DQL. These are categories within SQL, not separate programming languages.

### b) Explain the difference between HAVING and WHERE clauses.

Both WHERE and HAVING are used to filter data. WHERE filters individual rows based on specific conditions, while HAVING is mainly used to filter groups created by GROUP BY. Another difference is that HAVING can use aggregate functions such as COUNT, AVG and SUM, while WHERE cannot use them directly. There is also a difference in execution order, where WHERE comes before GROUP BY, which comes before HAVING.

### c) How to make sure you delete the correct rows?

Before deleting rows, you should use SELECT together with a WHERE clause to inspect the rows you intend to delete. Once you have confirmed that the correct rows are selected, you can use the same WHERE condition in your DELETE statement.

### d) How do you retrieve unique values in a column?

You use DISTINCT together with SELECT. For example, SELECT DISTINCT rental_rate FROM film; retrieves all unique rental prices from the film table.

### e) What does data transformation mean?

Data transformation means modifying, cleaning or restructuring data to make it more useful. For example, you might clean poorly structured data, correct inconsistencies or spelling errors, remove unnecessary whitespace or select only certain parts of the data. You can also perform calculations or use aggregate functions to create new information from existing data.

An example from Exercise 1 was converting salaries from USD to SEK and categorising them into different salary levels using CASE WHEN. The transformed data can either be displayed directly through SELECT or stored in a new table.

### f) How do you create a new row in a table?

You use INSERT INTO. For example:

INSERT INTO sql_course_structure (content, week, content_type)
VALUES ('02_setup_duckdb', 46, 'lecture');

INSERT INTO specifies which table the new row should be added to. The column list specifies which columns should receive values. The VALUES clause contains the actual data, where each value corresponds to a column in the same order.

In this example, '02_setup_duckdb' belongs to content, 46 belongs to week and 'lecture' belongs to content_type.

### g) What happens if you omit the WHERE clause in an UPDATE statement?

If you use UPDATE without a WHERE clause, all rows in the table will be updated. This is why WHERE is important when you only intend to modify specific rows.

### h) What happens if you omit the WHERE clause in a DELETE statement?

If you use DELETE without a WHERE clause, all rows in the table will be deleted. However, the table itself and its structure will remain intact. This is different from DROP TABLE, which removes the entire table.

### i) What is a conditional statement in SQL, and can it be used with SELECT?

A conditional statement or expression allows SQL to evaluate conditions and return different results depending on whether those conditions are met. A common example is CASE WHEN, which can use conditions such as BETWEEN, IN or comparison operators.

CASE WHEN can be used directly inside SELECT without modifying the original data. For example, in Exercise 1 I used CASE WHEN together with BETWEEN to categorise monthly salaries into different salary levels. DuckDB also supports the IF() function, which is a shorter alternative when choosing between two possible results.