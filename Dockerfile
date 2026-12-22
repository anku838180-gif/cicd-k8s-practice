FROM python:3.12-slim
LABEL org.opencontainers.image.source=https://github.com/anku838180-gif/cicd-k8s-practice
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
EXPOSE 5000
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]