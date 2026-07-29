from datetime import datetime


def calculate_fine(issue, per_day=20):
    """Calculate fine based on issue.due_date and current date.

    Returns fine (float) and days_late (int).
    """
    if not issue.due_date:
        return 0.0, 0
    now = datetime.utcnow()
    days_late = (now.date() - issue.due_date.date()).days
    if days_late > 0:
        return float(days_late * per_day), days_late
    return 0.0, 0


from functools import wraps
from flask import session, redirect, url_for


def login_required(fn):
    @wraps(fn)
    def wrapper(*args, **kwargs):
        if 'admin_id' not in session:
            return redirect(url_for('auth.login'))
        return fn(*args, **kwargs)
    return wrapper
