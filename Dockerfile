FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates unzip tar xz-utils && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://api.github.com/repos/h4ckf0r0day/obscura/releases/latest | grep -Eo 'https://[^"]*linux[^"]*(x86_64|amd64)[^"]*' | head -n 1 > /tmp/obscura_url.txt || true
RUN if [ -s /tmp/obscura_url.txt ]; then curl -fsSL "$(cat /tmp/obscura_url.txt)" -o /tmp/obscura_pkg && (tar -xf /tmp/obscura_pkg -C /usr/local/bin/ || install -m 755 /tmp/obscura_pkg /usr/local/bin/obscura); fi || true
COPY . /app
RUN if [ -f requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi
ENV PORT=8787
EXPOSE 8787
CMD ["sh", "-c", "python3 cloud_mcp_server.py --host 0.0.0.0 --port ${PORT:-8787}"]
