from flask import Blueprint, render_template, jsonify
from ..models import Book, Member, Issue
from .. import db
from datetime import datetime

bp = Blueprint('dashboard_bp', __name__)


@bp.route('/', endpoint='dashboard')
def dashboard():
    books_count = Book.query.count()
    members_count = Member.query.count()
    active_issues = Issue.query.filter_by(returned=False).count()
    return render_template('dashboard.html', books_count=books_count,
                           members_count=members_count, active_issues=active_issues)


@bp.route('/api/dashboard/stats')
def dashboard_stats():
    total_books = Book.query.count()
    total_members = Member.query.count()
    issued = Issue.query.filter_by(returned=False).count()
    # For demo: pending returns = issued
    pending_returns = issued
    return jsonify({
        'total_books': total_books,
        'total_members': total_members,
        'issued': issued,
        'pending_returns': pending_returns
    })


@bp.route('/api/dashboard/charts')
def dashboard_charts():
    # Return simple monthly series for last 6 months: returns, reservations, fines
    from ..models import ReturnRecord, Reservation
    from datetime import datetime
    now = datetime.utcnow()
    labels = []
    returns_data = []
    reserves_data = []
    fines_data = []
    # Build last 6 months (no external deps)
    for i in range(5, -1, -1):
        # compute year/month for i months ago
        month = now.month - i
        year = now.year
        while month <= 0:
            month += 12
            year -= 1
        start = datetime(year, month, 1)
        if month == 12:
            end = datetime(year + 1, 1, 1)
        else:
            end = datetime(year, month + 1, 1)
        label = start.strftime('%b %Y')
        labels.append(label)
        rcount = ReturnRecord.query.filter(ReturnRecord.return_date >= start, ReturnRecord.return_date < end).count()
        reserves = Reservation.query.filter(Reservation.reserved_at >= start, Reservation.reserved_at < end).count()
        fines_sum = db.session.query(db.func.coalesce(db.func.sum(ReturnRecord.fine_amount), 0)).filter(ReturnRecord.return_date >= start, ReturnRecord.return_date < end).scalar() or 0
        returns_data.append(rcount)
        reserves_data.append(reserves)
        fines_data.append(float(fines_sum))

    return jsonify({
        'labels': labels,
        'returns': returns_data,
        'reservations': reserves_data,
        'fines': fines_data
    })
