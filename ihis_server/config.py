import os

class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'ihis-super-secret-key-change-in-production')
    BASE_DIR = os.path.abspath('.')
    SQLALCHEMY_DATABASE_URI = os.environ.get(
        'DATABASE_URL',
        f"sqlite:///{os.path.join(BASE_DIR, 'database', 'ihis.db')}"
    )
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    UPLOAD_FOLDER = os.path.join(BASE_DIR, 'uploads')
