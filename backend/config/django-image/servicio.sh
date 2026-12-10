#!/bin/bash
set -e

# 1. Crear proyecto vacío si no existe manage.py
if [ ! -f "manage.py" ]; then
    echo "Creando proyecto Django vacío..."
    django-admin startproject final2026 .
fi

# 2. Crear y aplicar migraciones
echo "Generando y aplicando migraciones..."
python manage.py makemigrations --noinput
python manage.py migrate --noinput

# 3. Crear superusuario usando variables de entorno (.env)
if [ -n "$DJANGO_SUPERUSER_USERNAME" ] && [ -n "$DJANGO_SUPERUSER_PASSWORD" ]; then
    echo "Creando superusuario..."
    python manage.py createsuperuser --noinput || echo "El superusuario ya existe o no se pudo crear."
fi

# 4. Arrancar el servidor de desarrollo en el puerto 8000
echo "Iniciando servidor de desarrollo Django en 0.0.0.0:8000..."
exec python manage.py runserver 0.0.0.0:8000