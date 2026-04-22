# Python-to-SQL Server Connectivity

**Course:** IFT 200 — Information Modeling, Storage & Retrieval  
**Institution:** Arizona State University  
**Lab:** Lab 8 — Database Application Connectivity

---

## 📋 Overview

This lab connected a Python application to Microsoft SQL Server using the `pyodbc` library, demonstrating how applications interact with databases programmatically. The connection was established through ODBC Driver 18 inside the Spyder IDE (Anaconda distribution).

---

## 🔧 Environment

| Component | Tool |
|---|---|
| DBMS | Microsoft SQL Server 2022 |
| IDE | Spyder (Anaconda) |
| Python Library | `pyodbc` |
| Driver | ODBC Driver 18 for SQL Server |

---

## 📦 Installation

```bash
# Install pyodbc
pip install pyodbc

# Verify installation
python -c "import pyodbc; print(pyodbc.version)"
```

---

## 🔌 Connection Setup

```python
import pyodbc

# Establish connection to SQL Server
connection = pyodbc.connect(
    'DRIVER={ODBC Driver 18 for SQL Server};'
    'SERVER=localhost;'
    'DATABASE=StreamingDB;'
    'Trusted_Connection=yes;'
    'TrustServerCertificate=yes;'
)

cursor = connection.cursor()
print("Connection successful!")
```

---

## 📋 Query All Tables

```python
# Query all records from CUSTOMER table
cursor.execute("SELECT * FROM DBO.CUSTOMER")

rows = cursor.fetchall()
for row in rows:
    print(row)
```

---

## ➕ Insert a New Record

```python
# Insert a new customer record
cursor.execute("""
    INSERT INTO DBO.CUSTOMER 
    (CustomerID, FirstName, LastName, Email, ADDRESS, PAYMENTMETHOD, PhoneNumber)
    VALUES (?, ?, ?, ?, ?, ?, ?)
""", (101, 'Ryan', 'Baker', 'ryan@example.com', '123 Main St', 'Credit Card', '555-0100'))

# Commit the transaction
connection.commit()
print("Record inserted successfully!")
```

---

## ✅ Verify Insert

```python
# Print CUSTOMER table before and after insert to confirm
print("--- CUSTOMER TABLE ---")
cursor.execute("SELECT * FROM DBO.CUSTOMER")
for row in cursor.fetchall():
    print(row)
```

---

## 🔒 Best Practices

- Always use **parameterized queries** (the `?` placeholder pattern) — never string concatenation. This prevents SQL injection attacks.
- Always call `connection.commit()` after INSERT/UPDATE/DELETE operations
- Always close the connection when done: `connection.close()`
- Store connection strings in environment variables — never hardcode credentials in source code

---

## 🔐 Security Note

Parameterized queries are the single most important defense against **SQL injection** — one of the most common and dangerous web application vulnerabilities (OWASP Top 10). The `?` placeholder pattern used above ensures user input is always treated as data, never as executable SQL code.

---

## 📋 Lab Results

The script successfully:
- ✅ Connected to SQL Server using pyodbc
- ✅ Queried all tables in the StreamingDB database
- ✅ Inserted a new CUSTOMER row
- ✅ Confirmed the insert by printing the table before and after

---

[← Back to Portfolio](README.md)
