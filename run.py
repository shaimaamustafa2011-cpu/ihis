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
