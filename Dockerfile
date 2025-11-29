FROM python:3.11-slim

WORKDIR /app

# создание папки для базы
RUN mkdir -p /app/data

RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

COPY . .

RUN pip install --upgrade pip
RUN pip install -r requirements.txt

CMD ["python", "main.py"]
