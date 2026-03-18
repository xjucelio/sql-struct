# SQL E-Commerce Study Project

Welcome to the SQL E-Commerce Study Project! This repository is designed to help you learn and practice SQL by building a simulated database for an online store.

## 🗂️ Project Structure

The project is divided into three main script folders inside `db_scripts`:

- **`tables/`**: Contains the Data Definition Language (DDL) scripts to create the database schema (Tables).
- **`seeds/`**: Contains Data Manipulation Language (DML) scripts to populate the tables with initial dummy data (Inserts).
- **`migration/`**: Contains advanced logic such as Views and Stored Procedures.

Inside each of these folders, you will find scripts to combine the separate `.sql` files into a single `migration.sql` file.

## 🎓 Concepts Covered

This project includes practical examples of the following SQL concepts:

1.  **Primary Keys (`PRIMARY KEY`) & Auto-Increment (`IDENTITY`)**: Uniquely identifying records.
2.  **Foreign Keys (`FOREIGN KEY`)**: Establishing relationships between tables (e.g., a Product belongs to a Category).
3.  **Data Types**: `INT`, `VARCHAR`, `DECIMAL`, `DATETIME`, `TEXT`.
4.  **Data Population (`INSERT INTO`)**: How to seed your database with dummy data.
5.  **Views (`CREATE VIEW`)**: Creating virtual tables based on the result-set of an SQL statement (see `migration/01_views.sql`).
6.  **Stored Procedures (`CREATE PROCEDURE`)**: Writing reusable routines that encapsulate business logic and use Transactions (`BEGIN TRANSACTION`, `COMMIT`) and error handling (`RAISERROR`) (see `migration/02_procedures.sql`).

## 🛒 Database Schema

The database consists of 5 core tables:

1.  **Categories**: Product categories.
2.  **Products**: Items available for sale, linked to a Category.
3.  **Customers**: User information.
4.  **Orders**: Purchase records linked to a Customer.
5.  **OrderItems**: The specific products and quantities bought in a specific Order.

## 🚀 How to Run the Scripts

To make it easy to deploy the database, we use a script to combine all the numbered `.sql` files into one master file (`migration.sql`). 

We've provided this script in three languages so you can run it on any operating system! Choose the one you prefer and run it inside the `tables/`, `seeds/`, and `migration/` folders.

### For Windows Users (PowerShell)
```powershell
cd db_scripts	ables
.	o_migration.ps1
```

### For Linux/macOS Users (Bash)
Make sure the script has execute permissions first:
```bash
cd db_scripts/tables
chmod +x to_migration.sh
./to_migration.sh
```

### For Any System (Python)
If you have Python installed, you can use the cross-platform version:
```bash
cd db_scripts/tables
python to_migration.py
```

*Note: After running the script, a `migration.sql` file will be generated in the respective folder. You can then copy the contents of that file and execute it in your SQL Server IDE (like SSMS or Azure Data Studio).*

## 💡 Next Steps for your Study

1.  Try adding a new table, like `Reviews` (linked to `Products` and `Customers`).
2.  Write a query using `GROUP BY` to find the total sales per category.
3.  Modify the stored procedure to check if a user exists before placing an order.
