# Knowledge Base / Support Docs API — Database

**Phase 2 – Week 1 Capstone Project**

## 1. Project Overview

This project builds the PostgreSQL database foundation for a Knowledge Base / Support Docs API.

It uses PostgreSQL and raw SQL to create a relational database for managing users, knowledge-base documents, categories, and tags.

The database is designed to be connected to Django and a REST API in the following project phases.

The project demonstrates relational database design, SQL queries, database constraints, indexing, query performance analysis, and Python integration with PostgreSQL.

## 2. Technologies Used

- **PostgreSQL** – Relational database management system.
- **Python** – Connects to PostgreSQL and executes queries.
- **SQL** – Defines the schema, inserts sample data, and retrieves information.
- **psycopg2-binary** – Python adapter for PostgreSQL.
- **python-dotenv** – Loads configuration from environment variables.
- **Git and GitHub** – Version control and repository hosting.
- **pgAdmin** – PostgreSQL administration tool.

## 3. Project Structure

```text
week-1-knowledge-base/
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
├── scripts/
│   └── connect_db.py
├── docs/
│   └── erd.png
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

Create your local `.env` file in the project root using `.env.example` as a guide. It contains database credentials and must not be committed to GitHub. The virtual environment (`venv/`) is also created locally and excluded from version control.

## 4. Database Design

The database contains five tables:

| Table | Purpose |
|---|---|
| `users` | Stores users and document authors. |
| `categories` | Organizes documents into categories. |
| `documents` | Stores knowledge-base articles. |
| `tags` | Stores reusable document labels. |
| `document_tags` | Connects documents and tags through a many-to-many relationship. |

### Table Details

**users**
- `id` – Primary key.
- `name` – User's full name.
- `email` – Unique email address.
- `password_hash` – Hashed password.
- `is_active` – Account status.
- `created_at` – Account creation date.

**categories**
- `id` – Primary key.
- `name` – Category name.
- `slug` – Unique URL-friendly name.
- `description` – Category description.
- `created_at` – Creation date.

**documents**
- `id` – Primary key.
- `title` – Document title.
- `slug` – Unique URL-friendly title.
- `content` – Document content.
- `user_id` – Foreign key referencing `users`.
- `category_id` – Foreign key referencing `categories`.
- `status` – Document status, such as draft, published, or archived.
- `created_at` – Creation date.
- `updated_at` – Last update date.
- `deleted_at` – Timestamp used for soft deletion.

**tags**
- `id` – Primary key.
- `name` – Tag name.
- `slug` – Unique URL-friendly name.
- `created_at` – Creation date.

**document_tags**
- `document_id` – Foreign key referencing `documents`.
- `tag_id` – Foreign key referencing `tags`.
- Composite primary key: (`document_id`, `tag_id`).

### Entity Relationship Diagram

The ERD shows the database tables, columns, primary keys, foreign keys, and relationships.

![Knowledge Base ERD](docs/erd.png)

### Relationships

- One user can create many documents (1:N).
- One category can contain many documents (1:N).
- One document can have many tags.
- One tag can belong to many documents.
- The `document_tags` table implements the many-to-many relationship (M:N).

### Database Normalization

The database follows Third Normal Form (3NF) by separating users, categories, documents, and tags into appropriate tables and avoiding unnecessary duplication. For example, category details are stored in `categories` and referenced from `documents` through `category_id`. The many-to-many relationship between documents and tags is handled by `document_tags`.

## 5. Database Features

The schema implements:

- Primary keys and foreign keys.
- `NOT NULL`, `UNIQUE`, and `CHECK` constraints.
- Identity columns for automatically generated IDs.
- Appropriate PostgreSQL data types.
- Foreign-key relationships.
- Soft deletion using `documents.deleted_at`.
- Automatic `updated_at` timestamps using PostgreSQL triggers.

### Schema and Constraints

The database schema is defined in `database/schema.sql`. PostgreSQL data types used include:

- `SERIAL` / identity columns
- `INTEGER`
- `VARCHAR`
- `TEXT`
- `BOOLEAN`
- `TIMESTAMP`

The schema uses constraints to protect data integrity:

- **PRIMARY KEY** – Uniquely identifies each record.
- **FOREIGN KEY** – Establishes relationships between tables.
- **NOT NULL** – Requires a value in specified columns.
- **UNIQUE** – Prevents duplicate values in specified columns.
- **CHECK** – Validates values against specified conditions.

### Stretch Tasks

**Soft Delete:** Documents are marked as deleted by setting `deleted_at`, rather than immediately removing their records. This allows the application to retain the records while treating them as deleted.

**Automatic Timestamp Updates:** Triggers update `updated_at` when records in the users, categories, tags, or documents tables are modified.

## 6. Sample Data

The `database/seed.sql` file inserts sample knowledge-base data.

| Table | Records |
|---|---:|
| `users` | 5 |
| `categories` | 5 |
| `tags` | 15 |
| `documents` | 20 |
| `document_tags` | 60 |

The sample documents cover Python, Django, PostgreSQL, REST APIs, testing, and software engineering.

## 7. Database Setup Instructions

### Prerequisites

Install:

- Python 3
- PostgreSQL
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/GemmechuBekele/week-1-knowledge-base.git
cd week-1-knowledge-base
```

### Step 2: Create and Activate a Virtual Environment

Create the virtual environment:

```bash
python -m venv venv
```

Activate it using the command for your terminal.

**Git Bash on Windows:**

```bash
source venv/Scripts/activate
```

**Windows Command Prompt (CMD):**

```cmd
venv\Scripts\activate.bat
```

**Windows PowerShell:**

```powershell
.\venv\Scripts\Activate.ps1
```

**Linux/macOS:**

```bash
source venv/bin/activate
```

### Step 3: Install Dependencies

With the virtual environment activated, run:

```bash
python -m pip install -r requirements.txt
```

The main packages are:

- `psycopg2-binary`
- `python-dotenv`

### Step 4: Configure Environment Variables

Create a local `.env` file in the project root using `.env.example` as a guide.

```env
DB_NAME=knowledge_base_db
DB_USER=postgres
DB_PASSWORD=My_postgresql_password
DB_HOST=localhost
DB_PORT=5432
```

Replace the example password with your actual PostgreSQL password.

**Never commit `.env` or publish database credentials.**

### Step 5: Create the PostgreSQL Database

Open PostgreSQL:

```bash
psql -U postgres
```

Create the database:

```sql
CREATE DATABASE knowledge_base_db;
```

Exit the PostgreSQL prompt:

```sql
\q
```

### Step 6: Execute the Database Schema

From the project root, run:

```bash
psql -U postgres -d knowledge_base_db -f database/schema.sql
```

### Step 7: Insert Sample Data

```bash
psql -U postgres -d knowledge_base_db -f database/seed.sql
```

### Step 8: Execute Analytical Queries

```bash
psql -U postgres -d knowledge_base_db -f database/queries.sql
```

### Step 9: Create Database Indexes and Analyze Performance

First, run the query in [Section 9](#9-index-optimization-and-explain-analysis) and record its execution plan. Then create the index:

```bash
psql -U postgres -d knowledge_base_db -f database/indexes.sql
```

Refresh table statistics and run the same `EXPLAIN ANALYZE` query again to compare the plans.

### Step 10: Run the Python Connection Script

From the project root, with the virtual environment activated and `.env` configured, run:

```bash
python scripts/connect_db.py
```

The script reads database settings from `.env`, connects to PostgreSQL, executes test queries, displays results, handles connection errors, and closes the connection.

## 8. Analytical SQL Queries

The `database/queries.sql` file contains five analytical queries:

1. **Documents created by each user** – Counts documents created by each user.
2. **Documents in each category** – Counts documents belonging to each category.
3. **Most frequently used tags** – Identifies the tags used most frequently.
4. **Users with more than three documents** – Finds users who have created more than three documents.
5. **Documents associated with each tag** – Counts documents associated with each tag, including unused tags.

These queries demonstrate SQL concepts including `JOIN`, `LEFT JOIN`, `COUNT()`, `COUNT(DISTINCT)`, `GROUP BY`, `ORDER BY`, and `HAVING`.

## 9. Index Optimization and EXPLAIN Analysis

### Query Analyzed

The selected query retrieves active documents belonging to a particular category.

```sql
SELECT id, title, slug, created_at
FROM documents
WHERE category_id = 1
  AND deleted_at IS NULL;
```

### Index Created

```sql
CREATE INDEX IF NOT EXISTS idx_documents_category_active
ON documents (category_id)
WHERE deleted_at IS NULL;
```

This partial B-tree index is designed to support category-based searches for active documents. It contains entries only for documents whose `deleted_at` value is `NULL`.

### Analyze the Query

Use `EXPLAIN ANALYZE` to inspect the query execution plan:

```sql
EXPLAIN ANALYZE
SELECT id, title, slug, created_at
FROM documents
WHERE category_id = 1
  AND deleted_at IS NULL;
```

Refresh the table statistics after creating the index:

```sql
ANALYZE documents;
```

Run the identical `EXPLAIN ANALYZE` query again and compare the plans.

### Execution Plan Analysis

The initial and subsequent plans both reported a Sequential Scan.

The table contains only 20 documents, so PostgreSQL may reasonably decide that scanning the small table is less expensive than using the index.

The supplied measurements were:

| Measurement | Before | After ANALYZE |
|---|---:|---:|
| Scan method | Seq Scan | Seq Scan |
| Estimated rows | 1 | 5 |
| Actual rows | 5 | 5 |
| Execution time | 0.165 ms | 0.053 ms |
| Estimated cost | 1.25 | 1.25 |

The `ANALYZE` command refreshed table statistics and improved the estimated row count.

The measured execution time decreased, but this does not establish that the index caused the improvement because PostgreSQL used a Sequential Scan in both plans.

**Important:** Keep this comparison only if the same SQL query was used for both measurements. If the `SELECT` columns or conditions differed, rerun both plans using exactly the same statement and record the complete outputs before treating the measurements as a controlled comparison.

### What to Compare

- Scan type (Sequential Scan or Index Scan).
- Planning time.
- Execution time.
- Estimated and actual rows.
- Estimated query cost.

### Conclusion

The partial index was created to support active-document searches by category as the database grows.

The planner's decision to use a Sequential Scan on the current small dataset is reasonable. Index effectiveness should be evaluated again with a larger dataset and a representative query workload.

## 10. Python and PostgreSQL Connection

The Python connection script is `scripts/connect_db.py`. It uses:

- `psycopg2-binary` to connect to PostgreSQL.
- `python-dotenv` to load database settings from `.env`.
- SQL queries to test database access and retrieve information.

The script performs the following tasks:

1. Loads database configuration from `.env`.
2. Connects to PostgreSQL.
3. Reads and executes SQL queries.
4. Displays column names and query results.
5. Handles configuration, connection, and query execution errors.
6. Closes the database connection.

Run the script from the project root:

```bash
python scripts/connect_db.py
```

**Successful test output:**

```text
Successfully connected to PostgreSQL!
Database: knowledge_base_db
User: postgres
Active documents: 20
Database connection closed.
```

## 11. Dependencies

Install project dependencies using:

```bash
python -m pip install -r requirements.txt
```

The main packages are:

- `psycopg2-binary`
- `python-dotenv`

Keep `requirements.txt` in the repository so dependencies can be installed in another environment.

## 12. Security and Git

Keep local environment files and generated Python files out of version control. The `.gitignore` file should include at least:

```gitignore
venv/
.env
__pycache__/
*.pyc
```

Commit `.env.example` with placeholder values if it is provided, but never commit the real `.env` file or actual credentials.

## 13. Project Acceptance Checklist

- [x] Five required database tables created.
- [x] ERD designed and saved.
- [x] Primary keys and foreign keys implemented.
- [x] Database constraints implemented.
- [x] Database designed according to 3NF principles.
- [x] At least five users inserted.
- [x] At least five categories inserted.
- [x] At least ten tags inserted.
- [x] At least twenty documents inserted.
- [x] Document-tag relationships inserted.
- [x] Five analytical SQL queries executed successfully.
- [x] Database index created.
- [x] EXPLAIN analysis performed.
- [x] Soft delete implemented.
- [x] Automatic `updated_at` triggers implemented.
- [x] Python connection to PostgreSQL tested successfully.
- [x] README finalized and reviewed.
- [x] GitHub repository created.
- [x] Project pushed to GitHub.
- [x] GitHub Pull Request created and submitted.

## 14. Submission

This project will be submitted through a GitHub Pull Request.

The Pull Request will include:

- A clear title.
- A short project description.
- The ERD image or link.
- A summary of the SQL queries.
- Index analysis.
- Database setup instructions.
- Python execution instructions.

## 15. Conclusion

This project provided practical experience with Python environment setup, PostgreSQL configuration, relational database design, database constraints, Third Normal Form (3NF), sample data insertion, analytical SQL queries, indexing, query performance analysis, soft deletion, automatic timestamp updates, and connecting Python applications to PostgreSQL.

## 16. Author

**Gemmechu Bekele**

GitHub: [GemmechuBekele](https://github.com/GemmechuBekele)

Repository: [week-1-knowledge-base](https://github.com/GemmechuBekele/week-1-knowledge-base)
