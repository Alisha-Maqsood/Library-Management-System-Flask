from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from .config import Config

db = SQLAlchemy()


def create_app(config_class=Config):
    app = Flask(__name__, static_folder="static", template_folder="templates")
    app.config.from_object(config_class)

    db.init_app(app)

    with app.app_context():
        # Register auth blueprint
        from . import auth
        app.register_blueprint(auth.auth_bp, url_prefix='/auth')

        # Register module blueprints
        from .blueprints import books as books_bp
        from .blueprints import members as members_bp
        from .blueprints import issue as issue_bp
        from .blueprints import dashboard as dashboard_bp

        app.register_blueprint(dashboard_bp.bp)
        app.register_blueprint(books_bp.bp)
        app.register_blueprint(members_bp.bp)
        app.register_blueprint(issue_bp.bp)

        # Inject current admin into templates
        from flask import session
        from .models import Admin

        @app.context_processor
        def inject_user():
            admin = None
            admin_id = session.get('admin_id')
            if admin_id:
                admin = Admin.query.get(admin_id)
            return dict(current_admin=admin)

        # Require login for protected endpoints (skip auth and catalog search)
        @app.before_request
        def require_login():
            from flask import request, session, redirect, url_for
            endpoint = (request.endpoint or '')
            # allow auth endpoints, static files, and any catalog search endpoint
            if endpoint.startswith('auth.') or 'catalog_search' in endpoint or endpoint.startswith('static'):
                return None
            if 'admin_id' not in session:
                return redirect(url_for('auth.login'))

        # Initialize Flask-Migrate if available
        try:
            from flask_migrate import Migrate
            migrate = Migrate(app, db)
        except Exception:
            migrate = None

        # Create tables if they don't exist (safe for dev)
        try:
            db.create_all()
        except Exception:
            # If DB isn't reachable, skip automatic creation
            pass

    return app
