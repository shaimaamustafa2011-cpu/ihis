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
