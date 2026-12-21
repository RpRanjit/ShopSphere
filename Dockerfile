# 1. Start with an official Python image
FROM python:3.13-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy the dependency list first
COPY requirements.txt .

# 4. Install Python Dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the project files into the container
COPY . .

RUN SECRET_KEY=shopsphere-build-only-secret python manage.py collectstatic --noinput

# 6. Make Django available inside the container
EXPOSE 8000

# 7. Start the Django development server

# CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
CMD ["gunicorn", "config.wsgi:application", "--bind", "0.0.0.0:8000", "--workers", "2"]
