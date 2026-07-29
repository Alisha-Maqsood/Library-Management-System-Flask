from flask import Blueprint, render_template, request, redirect, url_for, flash, jsonify
from .. import db
from ..models import Member

bp = Blueprint('members_bp', __name__)


@bp.route('/members', endpoint='members')
def members():
    members = Member.query.order_by(Member.joined_at.desc()).all()
    return render_template('members.html', members=members)


@bp.route('/members/add', methods=['GET', 'POST'], endpoint='add_member')
def add_member():
    if request.method == 'POST':
        name = request.form.get('name')
        email = request.form.get('email')
        member = Member(name=name, email=email)
        db.session.add(member)
        db.session.commit()
        flash('Member added', 'success')
        return redirect(url_for('members_bp.members'))
    return render_template('add_member.html')


@bp.route('/members/<int:member_id>/edit', methods=['GET', 'POST'], endpoint='edit_member')
def edit_member(member_id):
    member = Member.query.get_or_404(member_id)
    if request.method == 'POST':
        member.name = request.form.get('name')
        member.email = request.form.get('email')
        db.session.commit()
        flash('Member updated', 'success')
        return redirect(url_for('members_bp.members'))
    return render_template('edit_member.html', member=member)


@bp.route('/members/<int:member_id>/delete', methods=['POST'], endpoint='delete_member')
def delete_member(member_id):
    member = Member.query.get_or_404(member_id)
    db.session.delete(member)
    db.session.commit()
    flash('Member deleted', 'success')
    return redirect(url_for('members_bp.members'))
