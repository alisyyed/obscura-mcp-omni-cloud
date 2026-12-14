FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates unzip tar xz-utils && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://api.github.com/repos/h4ckf0r0day/obscura/releases/latest | grep -Eo 'https://[^"]*obscura-x86_64-linux-stealth\.tar\.gz' | head -n 1 > /tmp/obscura_url.txt || true
RUN if [ -s /tmp/obscura_url.txt ]; then curl -fsSL "$(cat /tmp/obscura_url.txt)" -o /tmp/obscura_pkg.tar.gz && tar -xzf /tmp/obscura_pkg.tar.gz -C /usr/local/bin/ && chmod +x /usr/local/bin/obscura /usr/local/bin/obscura-worker && rm -f /tmp/obscura_pkg.tar.gz /tmp/obscura_url.txt; fi || true
COPY . /app
RUN if [ -f requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi
ENV PORT=8787
EXPOSE 8787
CMD ["sh", "-c", "python3 obscura_mcp_cloud_launcher.py --port ${PORT:-8787}"]
