import os


class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'dev-secret-key')
    # Read DATABASE_URL from env if provided; fallback to XAMPP local database
    SQLALCHEMY_DATABASE_URI = os.environ.get(
        'DATABASE_URL',
        'mysql+pymysql://root:@127.0.0.1/library_db'
    )
    SQLALCHEMY_TRACK_MODIFICATIONS = False

