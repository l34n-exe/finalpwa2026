FROM python:3.12.2-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /usr/src/app

COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r /tmp/requirements.txt

COPY servicio.sh /servicio.sh
RUN chmod +x /servicio.sh

EXPOSE 8000

ENTRYPOINT ["/servicio.sh"]