from flask import Blueprint, render_template, request, redirect, url_for, flash, jsonify
from .. import db
from ..models import Book
from sqlalchemy import or_
from datetime import datetime

bp = Blueprint('books_bp', __name__)


@bp.route('/books', endpoint='books')
def books():
    q = request.args.get('q')
    if q:
        books = Book.query.filter(
            or_(Book.title.ilike(f"%{q}%"), Book.author.ilike(f"%{q}%"), Book.isbn.ilike(f"%{q}%"))
        ).all()
    else:
        books = Book.query.order_by(Book.title).all()
    return render_template('books.html', books=books)


@bp.route('/books/add', methods=['GET', 'POST'], endpoint='add_book')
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
        return redirect(url_for('books_bp.books'))
    return render_template('add_book.html')


@bp.route('/books/<int:book_id>/edit', methods=['GET', 'POST'], endpoint='edit_book')
def edit_book(book_id):
    book = Book.query.get_or_404(book_id)
    if request.method == 'POST':
        book.title = request.form.get('title')
        book.author = request.form.get('author')
        book.isbn = request.form.get('isbn')
        copies = int(request.form.get('copies') or book.copies_total)
        diff = copies - book.copies_total
        book.copies_total = copies
        book.copies_available = max(0, book.copies_available + diff)
        db.session.commit()
        flash('Book updated', 'success')
        return redirect(url_for('books_bp.books'))
    return render_template('edit_book.html', book=book)


@bp.route('/books/<int:book_id>/delete', methods=['POST'], endpoint='delete_book')
def delete_book(book_id):
    book = Book.query.get_or_404(book_id)
    db.session.delete(book)
    db.session.commit()
    flash('Book deleted', 'success')
    return redirect(url_for('books_bp.books'))


@bp.route('/api/books')
def api_books():
    # Server-side DataTables support: simple implementation
    draw = int(request.args.get('draw', 1))
    start = int(request.args.get('start', 0))
    length = int(request.args.get('length', 10))
    search_value = request.args.get('search[value]', '')

    query = Book.query
    if search_value:
        query = query.filter(or_(Book.title.ilike(f"%{search_value}%"), Book.author.ilike(f"%{search_value}%"), Book.isbn.ilike(f"%{search_value}%")))

    total = Book.query.count()
    filtered = query.count()
    items = query.order_by(Book.title).offset(start).limit(length).all()

    data = []
    for b in items:
        data.append({
            'id': b.id,
            'title': b.title,
            'author': b.author,
            'isbn': b.isbn,
            'available': f"{b.copies_available}/{b.copies_total}"
        })

    return jsonify({
        'draw': draw,
        'recordsTotal': total,
        'recordsFiltered': filtered,
        'data': data
    })


@bp.route('/catalog', endpoint='catalog_search')
def catalog_search():
    q = request.args.get('q')
    results = []
    if q:
        results = Book.query.filter(
            or_(Book.title.ilike(f"%{q}%"), Book.author.ilike(f"%{q}%"), Book.isbn.ilike(f"%{q}%"))
        ).all()
    return render_template('catalog_search.html', results=results)
