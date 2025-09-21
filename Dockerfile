# Use Python 3.11 slim for compatibility with pandas 2.1.0 and numpy 1.26.5
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements first (for caching)
COPY requirements.txt .

# Upgrade pip and install dependencies
RUN pip install --upgrade pip setuptools wheel
RUN pip install --no-cache-dir -r requirements.txt

# Copy bot files
COPY . .

# Start bot
CMD ["python", "bot.py"]