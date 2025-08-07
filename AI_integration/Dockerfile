FROM python:3.12.2-slim

WORKDIR /app

# Copy requirements first for caching
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy ALL files (including main.py)
COPY . .

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "5001"]