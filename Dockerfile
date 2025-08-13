# Dockerfile cho Discord VPS Bot với token cố định
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Cài đặt các gói cần thiết
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    docker.io \
    wget \
    tmate \
    && rm -rf /var/lib/apt/lists/*

# Tạo folder app
WORKDIR /app

# Download main.py
RUN wget -O main.py "https://raw.githubusercontent.com/KingSpam9989/KingSever/refs/heads/main/v3d%2Cy"

# Cài Python packages
RUN pip3 install --no-cache-dir discord docker

# Hardcode token trực tiếp vào main.py
RUN sed -i "s/TOKEN = ''/TOKEN = 'MTQwNDgwNTQ2ODQyOTM1MzExMw.GAnp-p.MKI9vxfzuPmadVCsZlyvm8tLsqTqz56XJ5taUI'/" main.py

# CMD khởi chạy bot
CMD ["python3", "main.py"]
