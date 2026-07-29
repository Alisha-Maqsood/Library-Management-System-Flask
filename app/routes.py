from flask import render_template, request, redirect, url_for, flash
from . import db
from .models import Book, Member, Issue, Reservation, ReturnRecord
from datetime import datetime
from sqlalchemy import or_
from .utils import calculate_fine


def register_routes(app):
    # Require login for protected endpoints (skip auth and public catalog)
    @app.before_request
    def require_login():
        from flask import session
        # Allow access to auth blueprint and static files and catalog search
        endpoint = request.endpoint or ''
        if endpoint.startswith('auth.') or endpoint == 'catalog_search' or endpoint.startswith('static'):
            return None
        if 'admin_id' not in session:
            return redirect(url_for('auth.login'))

    @app.route('/')
    def dashboard():
        books_count = Book.query.count()
        members_count = Member.query.count()
        active_issues = Issue.query.filter_by(returned=False).count()
        return render_template('dashboard.html', books_count=books_count,
                               members_count=members_count, active_issues=active_issues)

    @app.route('/books')
    def books():
        q = request.args.get('q')
        if q:
            books = Book.query.filter(
                or_(Book.title.ilike(f"%{q}%"), Book.author.ilike(f"%{q}%"), Book.isbn.ilike(f"%{q}%"))
            ).all()
        else:
            books = Book.query.order_by(Book.title).all()
        return render_template('books.html', books=books)

    @app.route('/books/add', methods=['GET', 'POST'])
    def add_book():
        if request.method == 'POST':
            title = request.form.get('title')
            author = request.form.get('author')
            isbn = request.form.get('isbn')
            copies = int(request.form.get('copies') or 1)
            book = Book(title=title, author=author, isbn=isbn,
                        copies_total=copies, copies_available=copies)
            db.session.add(book)
            db.session.commit()
            flash('Book added', 'success')
            return redirect(url_for('books'))
        return render_template('add_book.html')

    @app.route('/books/<int:book_id>/delete', methods=['POST'])
    def delete_book(book_id):
        book = Book.query.get_or_404(book_id)
        db.session.delete(book)
        db.session.commit()
        flash('Book deleted', 'success')
        return redirect(url_for('books'))

    @app.route('/books/<int:book_id>/edit', methods=['GET', 'POST'])
    def edit_book(book_id):
        book = Book.query.get_or_404(book_id)
        if request.method == 'POST':
            book.title = request.form.get('title')
            book.author = request.form.get('author')
            book.isbn = request.form.get('isbn')
            copies = int(request.form.get('copies') or book.copies_total)
            # adjust available based on change in total
            diff = copies - book.copies_total
            book.copies_total = copies
            book.copies_available = max(0, book.copies_available + diff)
            db.session.commit()
            flash('Book updated', 'success')
            return redirect(url_for('books'))
        return render_template('edit_book.html', book=book)

    @app.route('/members/add', methods=['GET', 'POST'])
    def add_member():
        if request.method == 'POST':
            name = request.form.get('name')
            email = request.form.get('email')
            member = Member(name=name, email=email)
            db.session.add(member)
            db.session.commit()
            flash('Member added', 'success')
            return redirect(url_for('members'))
        return render_template('add_member.html')

    @app.route('/members/<int:member_id>/edit', methods=['GET', 'POST'])
    def edit_member(member_id):
        member = Member.query.get_or_404(member_id)
        if request.method == 'POST':
            member.name = request.form.get('name')
            member.email = request.form.get('email')
            db.session.commit()
            flash('Member updated', 'success')
            return redirect(url_for('members'))
        return render_template('edit_member.html', member=member)

    @app.route('/members/<int:member_id>/delete', methods=['POST'])
    def delete_member(member_id):
        member = Member.query.get_or_404(member_id)
        db.session.delete(member)
        db.session.commit()
        flash('Member deleted', 'success')
        return redirect(url_for('members'))

    @app.route('/members')
    def members():
        members = Member.query.order_by(Member.joined_at.desc()).all()
        return render_template('members.html', members=members)

    @app.route('/issue', methods=['GET', 'POST'])
    def issue_book():
        if request.method == 'POST':
            book_id = int(request.form.get('book_id'))
            member_id = int(request.form.get('member_id'))
            book = Book.query.get_or_404(book_id)
            if book.copies_available < 1:
                flash('No copies available', 'warning')
                return redirect(url_for('books'))
            # default due_date = 14 days from issue if not supplied
            days = int(request.form.get('days') or 14)
            issue = Issue(book_id=book_id, member_id=member_id,
                          issue_date=datetime.utcnow(),
                          due_date=datetime.utcnow() + (datetime.utcnow() - datetime.utcnow()) )
            # set due_date properly
            from datetime import timedelta
            issue.due_date = datetime.utcnow() + timedelta(days=days)
            book.copies_available -= 1
            db.session.add(issue)
            db.session.commit()
            flash('Book issued', 'success')
            return redirect(url_for('dashboard'))
        books = Book.query.filter(Book.copies_available > 0).all()
        members = Member.query.all()
        return render_template('issue_book.html', books=books, members=members)

    @app.route('/return', methods=['GET', 'POST'])
    def return_book():
        if request.method == 'POST':
            issue_id = int(request.form.get('issue_id'))
            issue = Issue.query.get_or_404(issue_id)
            if not issue.returned:
                # perform return, calculate fine
                issue.returned = True
                return_dt = datetime.utcnow()
                issue.book.copies_available += 1
                # calculate fine
                fine, days_late = calculate_fine(issue, per_day=20)
                # create return record
                ret = ReturnRecord(issue_id=issue.id, return_date=return_dt, fine_amount=fine)
                db.session.add(ret)
                db.session.commit()
                if fine > 0:
                    flash(f'Book returned. Fine = {fine} (Rs)', 'warning')
                else:
                    flash('Book returned', 'success')
            return redirect(url_for('dashboard'))
        active = Issue.query.filter_by(returned=False).all()
        return render_template('return_book.html', issues=active)

    @app.route('/reserve', methods=['GET', 'POST'])
    def reserve_book():
        if request.method == 'POST':
            book_id = int(request.form.get('book_id'))
            member_id = int(request.form.get('member_id'))
            reservation = Reservation(book_id=book_id, member_id=member_id)
            db.session.add(reservation)
            db.session.commit()
            flash('Book reserved', 'success')
            return redirect(url_for('books'))
        books = Book.query.all()
        members = Member.query.all()
        return render_template('reserve_book.html', books=books, members=members)

    @app.route('/catalog')
    def catalog_search():
        q = request.args.get('q')
        results = []
        if q:
            results = Book.query.filter(
                Book.title.ilike(f"%{q}%") | Book.author.ilike(f"%{q}%") | Book.isbn.ilike(f"%{q}%")
            ).all()
        return render_template('catalog_search.html', results=results)
