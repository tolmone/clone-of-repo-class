# CSCK542-A-Group-Project — University Record Management System

This project is a Record Management System (RMS) for a university, built as part of the CSCK542 module. It is designed to manage students, lecturers, courses, departments, programs, and research projects, with full support for querying and data interaction.

---

## Technologies Used

- PostgreSQL (Relational Database)
- pgAdmin (ERD Design & DB Management)
- Python (for interface & queries) [Planned/Work in Progress]
- SQL (Data Definition and Manipulation)
- Git & GitHub (Version Control)

---

## Project Structure

| File/Folder             | Description |
|--------------------------|-------------|
| `create_table_schema.sql` | SQL script to create all tables in the database |
| `users and roles.sql`     | Script for creating roles and assigning privileges |
| `latest_ERD.png`          | Visual Entity Relationship Diagram |
| `README.md`               | Project documentation |
| `mock_data.xlsx` *(optional)* | Dummy data for testing the system |

---
---

## Database Setup Instructions

1. Ensure PostgreSQL is installed.
2. Open `pgAdmin` or your preferred SQL interface.
3. Run the following in order:

```sql
-- Create users and assign roles
\i 'users and roles.sql'

-- Create tables
\i 'create_table_schema.sql'
```

---

## Database Access (Shared Neon Instance)

This project uses a shared, cloud-hosted PostgreSQL database provided via [Neon](https://neon.tech). It comes preloaded with mock data.

**No need to seed local data manually.**

Your `.env` or connection settings should use:

```
Host:     ep-cold-salad-abmhth32-pooler.eu-west-2.aws.neon.tech
Port:     5432
Database: neondb
User:     neondb_owner
Password: [provided securely]
SSL:      require
```

---

## Notes

- The mock data loader and Excel/CSV files were removed to reduce duplication and potential sync issues with the hosted DB.
- If needed in the future, a new loader script can be reintroduced for local testing or CI pipelines.
---

## Running Tests for Queries

This project uses `pytest` to validate that the main database queries return expected results.

To run all tests:

```bash
pytest tests/test_queries.py -v
```

Ensure your virtual environment is activated and the database connection is working before running tests.

If you see `ModuleNotFoundError: No module named 'app'`, make sure the Python path is set properly:

**For Windows (PowerShell):**

```powershell
$env:PYTHONPATH = "."
```

**For macOS/Linux:**

```bash
export PYTHONPATH=.
```

The test suite covers:

- Students enrolled in a specific course by a lecturer
- Final-year students with average grade > 70%
- Students not enrolled in any courses
- Faculty advisor info retrieval
- Lecturers by research expertise

Each test prints output to verify the query's behavior.
