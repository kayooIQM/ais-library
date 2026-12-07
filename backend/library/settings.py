"""Настройки Django-проекта АИС «Библиотека» (заготовка)."""
import os

SECRET_KEY = os.environ.get('DJANGO_SECRET_KEY', 'dev-only-key')
DEBUG = os.environ.get('DJANGO_DEBUG', '1') == '1'
ALLOWED_HOSTS = ['*'] if DEBUG else ['library.local']

INSTALLED_APPS = [
    'django.contrib.auth', 'django.contrib.contenttypes', 'django.contrib.sessions',
    'rest_framework',
    'apps.access', 'apps.readers', 'apps.catalog', 'apps.circulation',
    'apps.reservations', 'apps.fines', 'apps.reports', 'apps.notifications',
]

DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': os.environ.get('DB_NAME', 'library'),
        'USER': os.environ.get('DB_USER', 'library_app'),
        'PASSWORD': os.environ.get('DB_PASSWORD', ''),
        'HOST': os.environ.get('DB_HOST', 'localhost'),
        'ATOMIC_REQUESTS': True,
    }
}
LANGUAGE_CODE = 'ru-ru'
TIME_ZONE = 'Europe/Moscow'
