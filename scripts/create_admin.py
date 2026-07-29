"""Create an admin user for the LMS via SQLAlchemy.

Usage (PowerShell):
.\.venv\Scripts\Activate.ps1
python scripts\create_admin.py --username admin --password secret
"""
import argparse
from app import create_app
from app import db
from app.models import Admin
from werkzeug.security import generate_password_hash


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--username', required=True)
    parser.add_argument('--password', required=True)
    args = parser.parse_args()

    app = create_app()
    with app.app_context():
        pwd = generate_password_hash(args.password)
        existing = Admin.query.filter_by(username=args.username).first()
        if existing:
            existing.password_hash = pwd
            db.session.commit()
            print('Updated password for', args.username)
        else:
            admin = Admin(username=args.username, password_hash=pwd)
            db.session.add(admin)
            db.session.commit()
            print('Created admin', args.username)


if __name__ == '__main__':
    main()
