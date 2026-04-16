FROM node:22-slim
WORKDIR /app
RUN apt-get update && apt-get install -y openssl jq curl python3 build-essential git && rm -rf /var/lib/apt/lists/*
RUN npm install -g openclaw@2026.4.12
RUN mkdir -p /root/.openclaw
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
ENTRYPOINT ["/app/entrypoint.sh"]