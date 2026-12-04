# 🌌 Universe Database

A relational database project built with **PostgreSQL**.
The project represents a simplified model of the universe by organizing astronomical information into related tables. It demonstrates relational database design, primary keys, foreign keys, constraints, and SQL data types.

## 📋 Database Structure

The database is named `universe` and contains five tables.

| Table | Description |
|---|---|
| `galaxy` | Stores information about galaxies, including their names, types, ages, and numbers of stars and planets. |
| `star` | Stores information about stars, including their names, temperatures, ages, masses, and galaxy relationships. |
| `planet` | Stores information about planets, including their names, types, orbital periods, and parent stars. |
| `moon` | Stores information about moons, including their names, orbital periods, discovery years, and parent planets. |
| `satellite` | Stores information about artificial satellites, including launch years, masses, mission durations, and operational status. |

## 🔗 Database Relationships

The tables are connected using foreign keys:

```text
galaxy
  |
  | galaxy_id
  v
star
  |
  | star_id
  v
planet
  |
  | planet_id
  v
moon
```

The `satellite` table stores artificial satellite information independently.

## 🛠️ Technologies Used

- PostgreSQL
- SQL
- psql (PostgreSQL interactive terminal)

## 🎯 Project Requirements

This project practices the following database concepts:

- Creating and connecting to a PostgreSQL database.
- Creating tables with automatically incrementing primary keys.
- Defining primary keys and foreign keys.
- Establishing relationships between tables.
- Using `INT`, `NUMERIC`, `TEXT`, `BOOLEAN`, and `VARCHAR` data types.
- Applying `NOT NULL` and `UNIQUE` constraints.
- Inserting and organizing relational data.
- Maintaining referential integrity between related tables.

## 🚀 Getting Started

### 1. Connect to PostgreSQL

Open a terminal and run:

```bash
psql --username=freecodecamp --dbname=postgres
```

### 2. Create the database

```sql
CREATE DATABASE universe;
```

### 3. Connect to the database

```sql
\c universe
```

### 4. Explore the tables

List all tables:

```sql
\dt
```

Describe a table:

```sql
\d galaxy
```

View records:

```sql
SELECT * FROM galaxy;
```

## 💾 Database Backup and Restore

To save the database, run this command in a **Linux terminal**, not inside `psql`:

```bash
pg_dump -cC --inserts -U freecodecamp universe > universe.sql
```

This creates a `universe.sql` file containing the SQL commands needed to rebuild the database.

To restore the database, run:

```bash
psql -U postgres < universe.sql
```

## 📚 Learning Objectives

The main goal of this project is to develop practical experience with relational database design and PostgreSQL.

It is part of my journey toward becoming a backend software developer, building a foundation in databases and data management.

---

**Project:** Universe Database  
**Database Management System:** PostgreSQL  
**Course:** freeCodeCamp Relational Database Certification
