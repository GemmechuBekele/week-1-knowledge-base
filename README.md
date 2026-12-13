## Index Optimization and EXPLAIN Analysis

### Query Analyzed

The query retrieves active documents belonging to a
specific category.

```sql
SELECT id, title, slug, created_at
FROM documents
WHERE category_id = 1
  AND deleted_at IS NULL;



*Keep this comparison only if the same SQL query was used both times. Otherwise, rerun the comparison before adding the measurements.*

---

## 6. Step 6 status

<badge color="success">Index creation and initial analysis completed</badge>

You have successfully:
- Created an index for active documents by category.
- Refreshed PostgreSQL statistics.
- Examined execution plans.
- Identified why PostgreSQL chose a Sequential Scan.
- Compared the measured execution times.

**One final task:** Verify the index exists and rerun the identical query if the SELECT columns differed. Then Step 6 will be complete.

After that, we can move to **Step 7 — Python and PostgreSQL connection using `psycopg2` and `.env`**.


# Knowledge Base / Support Docs API — Database

**Phase 2 – Week 1 Capstone Project**

## 1. Project Overview

This project builds the PostgreSQL database foundation for a Knowledge Base / Support Docs API.

It uses PostgreSQL and raw SQL to create a relational database for managing users, knowledge-base documents, categories, and tags.

The database is designed to be connected to Django and a REST API in the following project phases.

## 2. Technologies Used

- PostgreSQL
- Python
- psycopg2
- python-dotenv
- SQL
- Git and GitHub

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

The actual `.env` file contains local database credentials and must not be committed to GitHub.

## 4. Database Design

The database contains five tables:

| Table | Purpose |
|---|---|
| users | Stores users and document authors. |
| documents | Stores knowledge-base articles. |
| categories | Organizes documents into categories. |
| tags | Stores reusable document labels. |
| document_tags | Connects documents and tags. |

### Entity Relationship Diagram

![Knowledge Base ERD](docs/erd.png)

### Relationships

- One user can create many documents.
- One category can contain many documents.
- One document can have many tags.
- One tag can belong to many documents.
- The `document_tags` table implements the many-to-many relationship.

### Database Normalization

The database follows Third Normal Form (3NF) by separating users, categories, documents, and tags into appropriate tables and avoiding unnecessary duplication.

## 5. Database Features

The schema implements:

- Primary keys and foreign keys.
- NOT NULL, UNIQUE, and CHECK constraints.
- Identity columns for automatically generated IDs.
- Appropriate PostgreSQL data types.
- Foreign-key relationships.
- Soft deletion using `documents.deleted_at`.
- Automatic `updated_at` timestamps using PostgreSQL triggers.

### Stretch Tasks

**Soft Delete:** Documents are marked as deleted by setting `deleted_at`, rather than immediately removing their records.

**Automatic Timestamp Updates:** Triggers update `updated_at` when records in the users, categories, tags, or documents tables are modified.

## 6. Sample Data

The `seed.sql` file inserts sample knowledge-base data.

| Table | Records |
|---|---:|
| users | 5 |
| categories | 5 |
| tags | 15 |
| documents | 20 |
| document_tags | 60 |

The sample documents cover Python, Django, PostgreSQL, REST APIs, testing, and software engineering.

## 7. Database Setup Instructions

### Prerequisites

Install:

- PostgreSQL
- Python
- Git

### Step 1: Clone the repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd week-1-knowledge-base
```

### Step 2: Create and activate a virtual environment

```bash
python -m venv venv
```

On Windows:

```bash
venv\Scripts\activate
```

### Step 3: Install dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure environment variables

Create a local `.env` file using `.env.example` as a guide.

```env
DB_NAME=knowledge_base_db
DB_USER=postgres
DB_PASSWORD=your_postgresql_password
DB_HOST=localhost
DB_PORT=5432
```

Replace the example password with your own PostgreSQL password.

**Never commit `.env` or publish database credentials.**

### Step 5: Create the PostgreSQL database

```sql
CREATE DATABASE knowledge_base_db;
```

### Step 6: Execute the database schema

From the project root:

```bash
psql -U postgres -d knowledge_base_db -f database/schema.sql
```

### Step 7: Insert sample data

```bash
psql -U postgres -d knowledge_base_db -f database/seed.sql
```

### Step 8: Execute analytical queries

```bash
psql -U postgres -d knowledge_base_db -f database/queries.sql
```

### Step 9: Create database indexes

```bash
psql -U postgres -d knowledge_base_db -f database/indexes.sql
```

### Step 10: Run the Python connection script

```bash
python scripts/connect_db.py
```

The script reads database settings from `.env`, connects to PostgreSQL, executes test queries, displays results, handles connection errors, and closes the connection.

## 8. Analytical SQL Queries

The `queries.sql` file contains five analytical queries:

1. Count documents created by each user.
2. Count documents belonging to each category.
3. Find the most frequently used tags.
4. Find users who created more than three documents.
5. Count documents associated with each tag, including unused tags.

The queries demonstrate JOIN operations, aggregate functions, GROUP BY, HAVING, filtering, and ordering.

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

This partial B-tree index is designed to support category-based searches for active documents.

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

**Note:** Rerun both plans using exactly the same SELECT statement and record the complete outputs here before treating these measurements as a final controlled comparison.

### Conclusion

The partial index was created to support active-document searches by category as the database grows.

The planner's decision to use a Sequential Scan on the current small dataset is reasonable. Index effectiveness should be evaluated again with a larger dataset and representative query workload.

## 10. Python and PostgreSQL Connection

The `scripts/connect_db.py` file uses:

- `psycopg2` to connect to PostgreSQL.
- `python-dotenv` to load environment variables.
- SQL queries to test database access and retrieve the active document count.

Run:

```bash
python scripts/connect_db.py
```

Successful test output:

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
pip install -r requirements.txt
```

The main packages are:

- `psycopg2-binary`
- `python-dotenv`

## 12. Project Acceptance Checklist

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
- [ ] README finalized and reviewed.
- [ ] GitHub repository created.
- [ ] Project pushed to GitHub.
- [ ] GitHub Pull Request created and submitted.

## 13. Submission

This project will be submitted through a GitHub Pull Request.

The Pull Request will include:

- A clear title.
- A short project description.
- The ERD image or link.
- A summary of the SQL queries.
- Index analysis.
- Database setup instructions.
- Python execution instructions.
