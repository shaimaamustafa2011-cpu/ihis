from flask import Flask
from app.models import db, User
from flask_login import LoginManager
from config import Config
import logging

login_manager = LoginManager()
login_manager.login_view = 'auth.login'

def create_app(config_class=Config):
    app = Flask(__name__)
    app.config.from_object(config_class)

    db.init_app(app)
    login_manager.init_app(app)

    logging.basicConfig(filename=app.config['AUDIT_LOG_PATH'], level=logging.INFO)

    @login_manager.user_loader
    def load_user(user_id):
        return User.query.get(int(user_id))

    from app.mod_auth.controllers import auth_bp
    from app.mod_clinical.controllers import clinical_bp
    from app.mod_ai.controllers import ai_bp
    
    app.register_blueprint(auth_bp, url_prefix='/auth')
    app.register_blueprint(clinical_bp, url_prefix='/clinical')
    app.register_blueprint(ai_bp, url_prefix='/api/ai')

    return app
