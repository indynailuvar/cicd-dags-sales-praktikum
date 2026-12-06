
FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY dags/ ./dags/
COPY src/ ./src/
COPY data/ ./data/

CMD ["python", "-m", "dags.sales_daily_dag"]
