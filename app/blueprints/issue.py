from flask import Blueprint, render_template, request, redirect, url_for, flash, jsonify
from .. import db
from ..models import Issue, Book, Member, ReturnRecord, Reservation
from datetime import datetime, timedelta
from ..utils import calculate_fine

bp = Blueprint('issue_bp', __name__)


@bp.route('/issue', methods=['GET', 'POST'], endpoint='issue_book')
def issue_book():
    if request.method == 'POST':
        book_id = int(request.form.get('book_id'))
        member_id = int(request.form.get('member_id'))
        book = Book.query.get_or_404(book_id)
        if book.copies_available < 1:
            flash('No copies available', 'warning')
            return redirect(url_for('books_bp.books'))
        days = int(request.form.get('days') or 14)
        issue = Issue(book_id=book_id, member_id=member_id,
                      issue_date=datetime.utcnow(), due_date=datetime.utcnow() + timedelta(days=days))
        book.copies_available -= 1
        db.session.add(issue)
        db.session.commit()
        flash('Book issued', 'success')
        return redirect(url_for('dashboard_bp.dashboard'))
    books = Book.query.filter(Book.copies_available > 0).all()
    members = Member.query.all()
    issues = Issue.query.order_by(Issue.issue_date.desc()).all()
    return render_template('issue_book.html', books=books, members=members, issues=issues)


@bp.route('/return', methods=['GET', 'POST'], endpoint='return_book')
def return_book():
    if request.method == 'POST':
        issue_id = int(request.form.get('issue_id'))
        issue = Issue.query.get_or_404(issue_id)
        if not issue.returned:
            issue.returned = True
            return_dt = datetime.utcnow()
            issue.book.copies_available += 1
            fine, days_late = calculate_fine(issue, per_day=20)
            ret = ReturnRecord(issue_id=issue.id, return_date=return_dt, fine_amount=fine)
            db.session.add(ret)
            db.session.commit()
            if fine > 0:
                flash(f'Book returned. Fine = {fine} (Rs)', 'warning')
            else:
                flash('Book returned', 'success')
        return redirect(url_for('dashboard_bp.dashboard'))
    active = Issue.query.filter_by(returned=False).order_by(Issue.due_date.asc()).all()
    issues_with_fines = []
    for i in active:
        fine, days_late = calculate_fine(i, per_day=20)
        issues_with_fines.append({'issue': i, 'fine': fine, 'days_late': days_late})
    return render_template('return_book.html', issues=issues_with_fines)


@bp.route('/reserve', methods=['GET', 'POST'], endpoint='reserve_book')
def reserve_book():
    if request.method == 'POST':
        book_id = int(request.form.get('book_id'))
        member_id = int(request.form.get('member_id'))
        reservation = Reservation(book_id=book_id, member_id=member_id)
        db.session.add(reservation)
        db.session.commit()
        flash('Book reserved', 'success')
        return redirect(url_for('books_bp.books'))
    books = Book.query.all()
    members = Member.query.all()
    reservations = Reservation.query.order_by(Reservation.reserved_at.desc()).all()
    return render_template('reserve_book.html', books=books, members=members, reservations=reservations)
