sudo apt update && sudo apt upgrade -y
iHIS/├── app/│   ├── __init__.py                  # App factory│   ├── extensions.py                # DB, Login, etc.│   ├── config.py                    # Config classes│   ││   ├── models/                      # SQLAlchemy models│   │   ├── __init__.py│   │   ├── user.py│   │   ├── patient.py│   │   ├── appointment.py│   │   ├── prescription.py│   │   ├── lab_order.py│   │   ├── radiology.py│   │   ├── audit_log.py│   │   └── medical_record.py│   ││   ├── modules/                     # Feature Blueprints│   │   ├── auth/│   │   │   ├── __init__.py│   │   │   ├── routes.py│   │   │   └── forms.py│   │   ├── patients/│   │   │   ├── __init__.py│   │   │   └── routes.py│   │   ├── appointments/│   │   ├── laboratory/│   │   ├── radiology/│   │   ├── pharmacy/│   │   ├── nursing/│   │   ├── admin/│   │   └── dashboard/│   ││   ├── api/                         # RESTful API v1│   │   ├── __init__.py│   │   ├── patients.py│   │   ├── appointments.py│   │   ├── lab.py│   │   └── ai_integration.py        # AI hooks│   ││   ├── ai/                          # AI Integration Layer│   │   ├── __init__.py│   │   ├── base_agent.py│   │   ├── clinical_decision.py│   │   ├── lab_analyzer.py│   │   └── drug_interaction.py│   ││   ├── security/│   │   ├── rbac.py│   │   └── audit.py│   ││   ├── templates/                   # Jinja2 HTML templates│   │   ├── base.html│   │   ├── auth/│   │   ├── dashboard/│   │   ├── patients/│   │   ├── lab/│   │   ├── radiology/│   │   └── pharmacy/│   ││   └── static/│       ├── css/│       ├── js/│       └── img/│├── migrations/                      # Flask-Migrate├── tests/├── .env├── requirements.txt├── run.py└── wsgi.py
cd iHIS
iHIS/├── app/│   ├── __init__.py                  # App factory│   ├── extensions.py                # DB, Login, etc.│   ├── config.py                    # Config classes│   ││   ├── models/                      # SQLAlchemy models│   │   ├── __init__.py│   │   ├── user.py│   │   ├── patient.py│   │   ├── appointment.py│   │   ├── prescription.py│   │   ├── lab_order.py│   │   ├── radiology.py│   │   ├── audit_log.py│   │   └── medical_record.py│   ││   ├── modules/                     # Feature Blueprints│   │   ├── auth/│   │   │   ├── __init__.py│   │   │   ├── routes.py│   │   │   └── forms.py│   │   ├── patients/│   │   │   ├── __init__.py│   │   │   └── routes.py│   │   ├── appointments/│   │   ├── laboratory/│   │   ├── radiology/│   │   ├── pharmacy/│   │   ├── nursing/│   │   ├── admin/│   │   └── dashboard/│   ││   ├── api/                         # RESTful API v1│   │   ├── __init__.py│   │   ├── patients.py│   │   ├── appointments.py│   │   ├── lab.py│   │   └── ai_integration.py        # AI hooks│   ││   ├── ai/                          # AI Integration Layer│   │   ├── __init__.py│   │   ├── base_agent.py│   │   ├── clinical_decision.py│   │   ├── lab_analyzer.py│   │   └── drug_interaction.py│   ││   ├── security/│   │   ├── rbac.py│   │   └── audit.py│   ││   ├── templates/                   # Jinja2 HTML templates│   │   ├── base.html│   │   ├── auth/│   │   ├── dashboard/│   │   ├── patients/│   │   ├── lab/│   │   ├── radiology/│   │   └── pharmacy/│   ││   └── static/│       ├── css/│       ├── js/│       └── img/│├── migrations/                      # Flask-Migrate├── tests/├── .env├── requirements.txt├── run.py└── wsgi.py
Is
mkdir iHIS
ihis/
│
├── config.py                 # Environment and application configurations
├── run.py                    # Application entry point
│
├── app/
│   ├── __init__.py           # App factory initialization
│   ├── models.py             # SQLAlchemy enterprise database schema
│   ├── forms.py              # Secure WTForms for validation
│   ├── audit.py              # Centralized audit logging mechanism
│   ├── ai_engine.py          # Pluggable AI integration orchestration engine
│   │
│   ├── routes/
│   │   ├── auth.py           # Login, registration, and session management
│   │   ├── clinical.py       # Doctor, Nurse, and Patient workflows
│   │   ├── ancillary.py      # Lab, Radiology, and Pharmacy modules
│   │   └── api.py            # Extensible RESTful API endpoints for AI consumption
│   │
│   └── templates/
│       ├── base.html         # Master layout with Bootstrap 5
│       ├── login.html        # Secure authentication view
│       ├── dashboard.html    # Role-based adaptive control panel
│       └── patient_file.html # Full Electronic Health Record (EHR) workspace
mkir ihis
ihis/
│
├── config.py                 # Environment and application configurations
├── run.py                    # Application entry point
│
├── app/
│   ├── __init__.py           # App factory initialization
│   ├── models.py             # SQLAlchemy enterprise database schema
│   ├── forms.py              # Secure WTForms for validation
│   ├── audit.py              # Centralized audit logging mechanism
│   ├── ai_engine.py          # Pluggable AI integration orchestration engine
│   │
│   ├── routes/
│   │   ├── auth.py           # Login, registration, and session management
│   │   ├── clinical.py       # Doctor, Nurse, and Patient workflows
│   │   ├── ancillary.py      # Lab, Radiology, and Pharmacy modules
│   │   └── api.py            # Extensible RESTful API endpoints for AI consumption
│   │
│   └── templates/
│       ├── base.html         # Master layout with Bootstrap 5
│       ├── login.html        # Secure authentication view
│       ├── dashboard.html    # Role-based adaptive control panel
│       └── patient_file.html # Full Electronic Health Record (EHR) workspace
mkdir ihis
cd ihis
tree
mkdir -p ~/ihis_project
cd ~/ihis_project
mkdir -p app/mod_auth app/mod_clinical app/mod_ai app/templates app/static/css app/static/js config
touch run.py config.py
touch app/__init__.py app/models.py app/mod_auth/__init__.py app/mod_auth/controllers.py app/mod_clinical/__init__.py app/mod_clinical/controllers.py app/mod_ai/__init__.py app/mod_ai/controllers.py
touch app/templates/base.html app/templates/login.html app/templates/dashboard.html
find . -not -path '*/.*'
# 1. Create a safe, isolated room for your Python tools
python3 -m venv venv
# 2. Turn on that isolated environment
source venv/bin/activate
# 3. Download the exact tools needed to run the web server
pip install flask flask-sqlalchemy flask-login werkzeug
# 4. Fire up your health system!
python run.py
cat << 'EOF' > setup_ihis.sh
#!/bin/bash

echo "🚀 Starting iHIS automated setup..."

# 1. Create Directories
mkdir -p app/mod_auth app/mod_clinical app/mod_ai app/templates app/static/css app/static/js config

# 2. Create config.py
cat << 'INNER_EOF' > config.py
import os

class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'super-secret-key-change-in-production')
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL', 'sqlite:///ihis.db')
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    AUDIT_LOG_PATH = os.path.join(os.path.abspath(os.path.dirname(__file__)), 'audit.log')
INNER_EOF

# 3. Create app/__init__.py
cat << 'INNER_EOF' > app/__init__.py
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
INNER_EOF

# 4. Create app/models.py
cat << 'INNER_EOF' > app/models.py
from flask_sqlalchemy import SQLAlchemy
from flask_login import UserMixin
from werkzeug.security import generate_password_hash, check_password_hash
from datetime import datetime

db = SQLAlchemy()

class User(UserMixin, db.Model):
    __tablename__ = 'users'
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(64), unique=True, nullable=False, index=True)
    email = db.Column(db.String(120), unique=True, nullable=False)
    password_hash = db.Column(db.String(128), nullable=False)
    role = db.Column(db.String(20), nullable=False, default='Nurse')

    def set_password(self, password):
        self.password_hash = generate_password_hash(password)

    def check_password(self, password):
        return check_password_hash(self.password_hash, password)

class Patient(db.Model):
    __tablename__ = 'patients'
    id = db.Column(db.Integer, primary_key=True)
    mrn = db.Column(db.String(50), unique=True, nullable=False, index=True)
    first_name = db.Column(db.String(50), nullable=False)
    last_name = db.Column(db.String(50), nullable=False)
    dob = db.Column(db.Date, nullable=False)
    gender = db.Column(db.String(20), nullable=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
INNER_EOF

# 5. Create app/mod_auth/__init__.py
touch app/mod_auth/__init__.py

# 6. Create app/mod_auth/controllers.py
cat << 'INNER_EOF' > app/mod_auth/controllers.py
from flask import Blueprint, render_template, redirect, url_for, request, flash
from flask_login import login_user, logout_user, login_required, current_user
from app.models import User
import logging

auth_bp = Blueprint('auth', __name__)

@auth_bp.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        username = request.form.get('username')
        password = request.form.get('password')
        user = User.query.filter_by(username=username).first()
        
        if user and user.check_password(password):
            login_user(user)
            logging.info(f"User {username} logged in successfully.")
            return redirect(url_for('clinical.dashboard'))
        
        flash('Invalid username or password', 'danger')
    return render_template('login.html')

@auth_bp.route('/logout')
@login_required
def logout():
    logout_user()
    return redirect(url_for('auth.login'))
INNER_EOF

# 7. Create app/mod_clinical/__init__.py
touch app/mod_clinical/__init__.py

# 8. Create app/mod_clinical/controllers.py
cat << 'INNER_EOF' > app/mod_clinical/controllers.py
from flask import Blueprint, render_template, abort
from flask_login import login_required, current_user
from functools import wraps

clinical_bp = Blueprint('clinical', __name__)

def roles_accepted(*roles):
    def wrapper(f):
        @wraps(f)
        def decorated_view(*args, **kwargs):
            if current_user.role not in roles:
                abort(403)
            return f(*args, **kwargs)
        return decorated_view
    return wrapper

@clinical_bp.route('/dashboard')
@login_required
def dashboard():
    return render_template('dashboard.html', user=current_user)
INNER_EOF

# 9. Create app/mod_ai/__init__.py
touch app/mod_ai/__init__.py

# 10. Create app/mod_ai/controllers.py
cat << 'INNER_EOF' > app/mod_ai/controllers.py
from flask import Blueprint, request, jsonify
from flask_login import login_required
from app.mod_clinical.controllers import roles_accepted

ai_bp = Blueprint('ai', __name__)

@ai_bp.route('/analyze-clinical-notes', methods=['POST'])
@login_required
@roles_accepted('Doctor', 'Nurse')
def analyze_notes():
    data = request.get_json()
    clinical_text = data.get('text', '')

    if not clinical_text:
        return jsonify({"error": "No clinical text provided"}), 400

    ai_insights = {
        "suggested_icd10": ["J06.9"],
        "risk_signals": "Low Focus",
        "confidence_score": 0.94
    }
    return jsonify({"status": "success", "insights": ai_insights}), 200
INNER_EOF

# 11. HTML Templates
cat << 'INNER_EOF' > app/templates/base.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>iHIS System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <nav class="navbar navbar-dark bg-dark mb-4">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">iHIS Platform</a>
            {% if current_user.is_authenticated %}
            <span class="navbar-text text-white">
                Role: <strong>{{ current_user.role }}</strong> | <a href="{{ url_for('auth.logout') }}" class="btn btn-sm btn-danger ms-2">Logout</a>
            </span>
            {% endif %}
        </div>
    </nav>
    <div class="container">
        {% block content %}{% endblock %}
    </div>
</body>
</html>
INNER_EOF

cat << 'INNER_EOF' > app/templates/login.html
{% extends 'base.html' %}
{% block content %}
<div class="row justify-content-center">
    <div class="col-md-4">
        <div class="card shadow-sm mt-5">
            <div class="card-body">
                <h3 class="card-title text-center mb-4">iHIS Secure Login</h3>
                {% with messages = get_flashed_messages(with_categories=true) %}
                    {% if messages %}
                        {% for category, message in messages %}
                            <div class="alert alert-{{ category }} text-center py-2">{{ message }}</div>
                        {% endfor %}
                    {% endif %}
                {% endwith %}
                <form method="POST">
                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" name="username" class="form-control" required placeholder="doctor_house">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control" required placeholder="securepass123">
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Sign In</button>
                </form>
            </div>
        </div>
    </div>
</div>
{% endblock %}
INNER_EOF

cat << 'INNER_EOF' > app/templates/dashboard.html
{% extends 'base.html' %}
{% block content %}
<div class="p-5 mb-4 bg-white rounded-3 shadow-sm">
    <h2>Welcome back, {{ user.username }}</h2>
    <p class="text-muted">Dynamic Role-Based Portal Environment.</p>
    <hr>
    <div class="card mt-4">
        <div class="card-header bg-primary text-white">iHIS AI Engine Connection</div>
        <div class="card-body">
            <textarea id="ai-text-input" class="form-control" rows="3" placeholder="Type medical chart notes here..."></textarea>
            <button class="btn btn-outline-primary mt-2" onclick="triggerAIAnalysis()">Process Clinical Data</button>
            <pre id="ai-output" class="mt-3 p-2 bg-light border rounded d-none"></pre>
        </div>
    </div>
</div>
<script>
function triggerAIAnalysis() {
    const text = document.getElementById('ai-text-input').value;
    const outputBox = document.getElementById('ai-output');
    fetch('/api/ai/analyze-clinical-notes', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ text: text })
    })
    .then(res => res.json())
    .then(data => {
        outputBox.classList.remove('d-none');
        outputBox.innerText = JSON.stringify(data.insights, null, 2);
    })
    .catch(err => console.error(err));
}
</script>
{% endblock %}
INNER_EOF

# 12. Create run.py
cat << 'INNER_EOF' > run.py
from app import create_app, db
from app.models import User

app = create_app()

if __name__ == '__main__':
    with app.app_context():
        db.create_all()
        if not User.query.filter_by(username='doctor_house').first():
            doc = User(username='doctor_house', email='house@ihis.org', role='Doctor')
            doc.set_password('securepass123')
            db.session.add(doc)
            db.session.commit()
            print("\n🌟 System Database Ready!")
            print("👤 Default Account Created:")
            print("   👉 Username: doctor_house")
            print("   👉 Password: securepass123\n")
            
    app.run(host='0.0.0.0', port=5000, debug=True)
INNER_EOF

chmod +x setup_ihis.sh
./setup_ihis.sh
rm setup_ihis.sh
EOF

bash setup_ihis.sh
curl -sL https://gist.githubusercontent.com/the-ai-collaborator/6bf6a3b04cda3dfbc9581898744b74fa/raw/setup_ihis.sh -o setup.sh && bash setup.sh
nano setup.sh
