from app import create_app
import argparse


def run():
    app = create_app()
    app.run(host='0.0.0.0', port=5000, debug=True)


def create_admin_cli(username, password):
    app = create_app()
    with app.app_context():
        # import here to avoid import-time side-effects
        from app.auth import create_admin
        admin = create_admin(username, password)
        print('Admin created/updated:', admin.username)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--create-admin', action='store_true', help='Create an admin user')
    parser.add_argument('--username')
    parser.add_argument('--password')
    args = parser.parse_args()
    if args.create_admin:
        if not args.username or not args.password:
            print('Provide --username and --password when using --create-admin')
            return
        create_admin_cli(args.username, args.password)
    else:
        run()


if __name__ == '__main__':
    main()
