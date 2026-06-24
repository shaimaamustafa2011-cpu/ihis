from flask import Flask, jsonify, render_template, request, redirect, url_for
from flask_sqlalchemy import SQLAlchemy
from flask_login import LoginManager, UserMixin, login_user, login_required, logout_user, current_user

db = SQLAlchemy()
login_manager = LoginManager()

class User(db.Model, UserMixin):
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(50), unique=True, nullable=False)
    password = db.Column(db.String(100), nullable=False)

class Patient(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)
    age = db.Column(db.Integer, nullable=False)
    condition = db.Column(db.String(200), nullable=False)
    
    # Echo Fields
    ejection_fraction = db.Column(db.String(10), nullable=True, default="N/A")
    echo_findings = db.Column(db.Text, nullable=True, default="No report attached.")
    
    # New Coronary Angiography Fields
    angio_access = db.Column(db.String(50), nullable=True, default="N/A")
    angio_dominance = db.Column(db.String(50), nullable=True, default="N/A")
    angio_findings = db.Column(db.Text, nullable=True, default="No report attached.")

@login_manager.user_loader
def load_user(user_id):
    return db.session.get(User, int(user_id))

def create_app():
    app = Flask("app")
    
    from config import Config
    app.config.from_object(Config)
    if not app.config.get('SECRET_KEY'):
        app.config['SECRET_KEY'] = 'ihis-hospital-secret-key-987'

    db.init_app(app)
    login_manager.init_app(app)
    login_manager.login_view = 'login'

    @app.route('/health')
    def health():
        return jsonify({"status": "healthy"})

    @app.route('/')
    @login_required
    def home():
        all_patients = Patient.query.all()
        
        total_patients = len(all_patients)
        avg_age = 0
        low_ef_count = 0
        
        if total_patients > 0:
            total_age = sum([p.age for p in all_patients])
            avg_age = round(total_age / total_patients, 1)
            
            for p in all_patients:
                if p.ejection_fraction and p.ejection_fraction != "N/A":
                    try:
                        clean_ef = int(''.join(filter(str.isdigit, p.ejection_fraction)))
                        if clean_ef < 40:
                            low_ef_count += 1
                    except ValueError:
                        pass

        return render_template('index.html', 
                               patients=all_patients, 
                               total=total_patients, 
                               avg_age=avg_age, 
                               low_ef=low_ef_count)

    @app.route('/login', methods=['GET', 'POST'])
    def login():
        if request.method == 'POST':
            username = request.form.get('username')
            password = request.form.get('password')
            user = User.query.filter_by(username=username).first()
            if user and user.password == password:
                login_user(user)
                return redirect(url_for('home'))
            return render_template('index.html', error="Invalid credentials. Try admin / adminpassword")
        return render_template('index.html')

    @app.route('/logout')
    @login_required
    def logout():
        logout_user()
        return redirect(url_for('login'))

    @app.route('/register', methods=['POST'])
    @login_required
    def register_patient():
        name = request.form.get('name')
        age = request.form.get('age')
        condition = request.form.get('condition')
        
        ef = request.form.get('ejection_fraction') or "N/A"
        echo_find = request.form.get('echo_findings') or "No report attached."
        
        access = request.form.get('angio_access') or "N/A"
        dominance = request.form.get('angio_dominance') or "N/A"
        angio_find = request.form.get('angio_findings') or "No report attached."
        
        new_patient = Patient(
            name=name, age=age, condition=condition, 
            ejection_fraction=ef, echo_findings=echo_find,
            angio_access=access, angio_dominance=dominance, angio_findings=angio_find
        )
        db.session.add(new_patient)
        db.session.commit()
        return redirect(url_for('home'))

    @app.route('/delete/<int:id>', methods=['POST'])
    @login_required
    def delete_patient(id):
        patient = db.session.get(Patient, id)
        if patient:
            db.session.delete(patient)
            db.session.commit()
        return redirect(url_for('home'))

    with app.app_context():
        db.create_all()
        if not User.query.filter_by(username='admin').first():
            admin_user = User(username='admin', password='adminpassword')
            db.session.add(admin_user)
            db.session.commit()

    return app

app = create_app()
app.run(host='0.0.0.0', port=5000, debug=True)
