import os

class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'super-secret-key-change-in-production')
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL', 'sqlite:///ihis.db')
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    AUDIT_LOG_PATH = os.path.join(os.path.abspath(os.path.dirname(__file__)), 'audit.log')
