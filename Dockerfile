FROM python:3.14-slim

RUN apt-get update && \
    apt-get install -y wget gnupg unzip fonts-liberation && \
    wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb && \
    apt install -y ./google-chrome-stable_current_amd64.deb && \
    rm google-chrome-stable_current_amd64.deb && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN useradd -m chromeuser

RUN mkdir -p /home/chromeuser/chrome-data && \
    mkdir -p /home/chromeuser/downloads && \
    mkdir -p /output && \
    chown -R chromeuser:chromeuser /home/chromeuser && \
    chown -R chromeuser:chromeuser /output

USER chromeuser
WORKDIR /home/chromeuser

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV CHROME_USER_DATA_DIR="/home/chromeuser/chrome-data"
ENV DOWNLOAD_DIR="/home/chromeuser/downloads"
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

CMD ["python3", "-m", "main"]

