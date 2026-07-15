# Library Management System (Flask + MySQL)

This is a simple starter scaffold for a Library Management System built with Flask, SQLAlchemy and MySQL.

Quick start

1. Create a virtual environment and activate it (PowerShell):

```powershell
python -m venv .venv; .\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

2. Prepare MySQL (XAMPP)

- Start MySQL from the XAMPP control panel.
- Create the database and tables by running the SQL script located at `sql/create_tables.sql`.

From PowerShell (example):

```powershell
# Import the SQL script into MySQL. You'll be prompted for the root password.
mysql -u root -p < sql\create_tables.sql
```

Or use phpMyAdmin (http://localhost/phpmyadmin) to import `sql/create_tables.sql`.

3. Configure your database connection (MySQL) by setting the `DATABASE_URL` environment variable. Example for XAMPP default root user (replace password and user as needed):

```powershell
$env:DATABASE_URL = 'mysql+pymysql://root:password@127.0.0.1/library_db'
```

4. Run the app (development):

```powershell
python app.py
```

Files

- `app/` - Flask package
  - `__init__.py` - app factory and DB init
  - `config.py` - configuration (use env vars)
  - `models.py` - SQLAlchemy models (books, members, issues, returns, reservations, categories, admin)
  - `routes.py` - page routes and logic (book/member CRUD, issue, return, reserve, search)
  - `utils.py` - helper (fine calculation)
  - `templates/` - HTML templates (Bootstrap)
  - `static/` - CSS/JS/assets
- `app.py` - runner for development (preferred)
- `run.py` - alternate runner
- `sql/create_tables.sql` - MySQL schema and sample data
- `requirements.txt` - dependencies

Notes

- This scaffold is intended for development and demonstration. For production, use a proper WSGI server (gunicorn, waitress), secure secrets and hash admin passwords.
- The DB models are minimal; extend validations and constraints as needed.
- If you change the DB schema manually, re-run `sql/create_tables.sql` or adjust accordingly.
