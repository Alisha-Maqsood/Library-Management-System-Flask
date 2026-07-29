from flask import Blueprint, render_template, request, redirect, url_for, flash, session
from werkzeug.security import check_password_hash, generate_password_hash
from .models import Admin
from . import db
from werkzeug.security import generate_password_hash

auth_bp = Blueprint('auth', __name__, template_folder='templates')


@auth_bp.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        username = request.form.get('username')
        password = request.form.get('password')
        admin = Admin.query.filter_by(username=username).first()
        if admin and check_password_hash(admin.password_hash, password):
            session.clear()
            session['admin_id'] = admin.id
            flash('Logged in', 'success')
            return redirect(url_for('dashboard_bp.dashboard'))
        flash('Invalid credentials', 'danger')
    return render_template('login.html')


@auth_bp.route('/logout')
def logout():
    session.clear()
    flash('Logged out', 'info')
    return redirect(url_for('auth.login'))


def create_admin(username, password):
    """Helper to create an admin record programmatically."""
    pwd = generate_password_hash(password)
    existing = Admin.query.filter_by(username=username).first()
    if existing:
        existing.password_hash = pwd
        db.session.commit()
        return existing
    admin = Admin(username=username, password_hash=pwd)
    db.session.add(admin)
    db.session.commit()
    return admin
