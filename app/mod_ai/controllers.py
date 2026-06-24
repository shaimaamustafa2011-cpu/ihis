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
