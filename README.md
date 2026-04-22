# 🗄️ On-Demand Streaming Database — SQL Portfolio

**Ryan Baker** | Arizona State University | IFT 200 — Information Modeling, Storage & Retrieval  
🪖 U.S. Marine Corps Veteran | B.S. Information Technology — Cybersecurity Concentration

---

## 📋 Overview

This repository documents the design, implementation, and querying of a relational database system modeled after a real-world **on-demand streaming platform** (think Netflix architecture). The project spans the full database development lifecycle — from conceptual design through physical implementation and Python connectivity.

All work was completed as part of undergraduate coursework at Arizona State University using **Microsoft SQL Server 2022** and **SQL Server Management Studio (SSMS)**.

---

## 🗂️ Project Contents

| File | Description |
|------|-------------|
| [er-diagram-design.md](er-diagram-design.md) | Entity-Relationship and EER diagram design documentation |
| [schema.sql](schema.sql) | Full database schema — tables, constraints, foreign keys |
| [queries.sql](queries.sql) | SELECT queries, JOINs, and parameterized statements |
| [python-connectivity.md](python-connectivity.md) | Python-to-SQL Server connectivity using pyodbc |

---

## 🏗️ Database Architecture

The streaming platform database models the following real-world entities:

```
CUSTOMER ──< CUSTOMERSUBSCRIPTION >── SUBSCRIPTION
    |
    └──< WATCHHISTORY >── VIDEOITEM ──< VIDEOITEMGENRE >── GENRE
    |                         |
    └──< PAYMENT              ├── MOVIE_ITEM
                              ├── TV_EPISODE
                              └── TV_SHOW
```

---

## 🧠 Skills Demonstrated

- **Conceptual Design** — Entity-Relationship (ER) and Enhanced ER (EER) modeling
- **Schema Design** — Normalized relational schema with primary keys, foreign keys, and constraints
- **SQL DDL** — `CREATE TABLE`, `CONSTRAINT`, `IDENTITY`, `UNIQUE`, `CHECK`, `FOREIGN KEY`
- **SQL DML** — `INSERT`, `UPDATE`, `DELETE`, `SELECT`, `JOIN`
- **Database Security** — Constraint enforcement, data integrity validation
- **Python Integration** — `pyodbc` library connecting Python to SQL Server
- **Subclass Modeling** — EER specialization with disjointness and participation constraints

---

## 🔧 Tools & Technologies

`Microsoft SQL Server 2022` `SSMS` `Python` `pyodbc`  
`Draw.io` `ERD Plus` `Spyder (Anaconda)` `ODBC Driver 18`

---

## 🔐 Cybersecurity Relevance

Database knowledge is essential in cybersecurity:

| Database Skill | Security Application |
|---|---|
| Schema design | Understanding data structures targeted in SQL injection attacks |
| Query writing | Log analysis and threat hunting in SIEM databases |
| Constraint enforcement | Data integrity validation — detecting unauthorized modifications |
| Python-SQL connectivity | Building security automation and log analysis tools |
| Access control concepts | Implementing least-privilege database user permissions |

---

## 👤 About Me

I'm a second-year Cybersecurity student at Arizona State University and U.S. Marine Corps veteran transitioning into the cybersecurity field with a goal of becoming an educator and protecting small businesses.

- 🔗 [LinkedIn](https://www.linkedin.com/in/ryanbaker18)
- 🐙 [GitHub](https://github.com/MajorBaker69)
- 🎓 Arizona State University — B.S. Information Technology, Cybersecurity Concentration (Expected 2027)

---

## 📄 License

This project is shared for educational purposes under the [MIT License](LICENSE).
