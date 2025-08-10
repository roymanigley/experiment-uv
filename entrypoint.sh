#!/bin/sh
uv run --only-group prod manage.py collectstatic
uv run --only-group prod manage.py migrate
uv run --only-group prod manage.py shell -c "
from django.contrib.auth import get_user_model;
User = get_user_model();
if not User.objects.filter(username='admin').exists():
    User.objects.create_superuser('admin', 'admin@example.com', 'admin')
    print('created user "admin" with password "admin"')
"
uv run --only-group prod gunicorn config.wsgi --bind 0.0.0.0:8000 --workers 5
