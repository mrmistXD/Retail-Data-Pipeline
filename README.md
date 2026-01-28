# Retail-Data-Pipeline
n end-to-end data pipeline using MySQL, Python, and R to simulate and analyze retail sales
Project Overview
This project demonstrates an end-to-end data pipeline. It involves designing a database in MySQL, generating synthetic data with Python, and performing data analysis in R.

Tech Stack
Database: MySQL

Languages: Python, R

Libraries: mysql-connector, Faker, ggplot2, DBI

Architecture
MySQL: Created a relational schema with three tables: Products, Stores, and Sales. Established Primary and Foreign Keys to maintain data integrity.

Python: Developed a script using the Faker library to generate 200 random sales records and insert them into the MySQL database.

R: Connected RStudio to the database to query the data and create a bar chart showing total units sold by product category.

How to Use
Run the SQL scripts in the sql_scripts/ folder to create the database and tables.

Open the Python script in python_scripts/. You must replace the placeholder in the password variable with your local MySQL database password for the script to connect.

Run the Python script to populate the tables.

Open the R script in r_analysis/ and update the password field with your local MySQL database password.

Run the R script to generate the final visualization.

Final Result
The project results in a clear visualization of sales trends, proving the ability to move data from a raw state to a finished analytical report.
