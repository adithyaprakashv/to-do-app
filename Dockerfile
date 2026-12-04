FROM python:3.9-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONNUMBUFFERED=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

Expose 8000

CMD ["sh", "-c", "python manage.py migrate --noinput && python manage.py runserver  0.0.0.0:8000"]
