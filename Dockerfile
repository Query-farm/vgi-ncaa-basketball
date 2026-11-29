# syntax=docker/dockerfile:1
FROM python:3.14-slim

ARG VERSION=0.3.1
ARG GIT_COMMIT=unknown
ARG SOURCE_URL=https://github.com/Query-farm/vgi-ncaa-basketball

LABEL org.opencontainers.image.title="vgi-ncaa-basketball" \
      org.opencontainers.image.description="Read-only NCAA Division I basketball connector for VGI" \
      org.opencontainers.image.source="${SOURCE_URL}" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.revision="${GIT_COMMIT}" \
      org.opencontainers.image.licenses="MIT"

ENV HOME=/home/vgi \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# The worker writes per-user state under $HOME (vgi-python keeps ~/.local/state/vgi, caches go
# to ~/.cache), so vgi gets a real home it owns. /app stays root-owned and read-only.
RUN groupadd --system vgi \
    && useradd --system --gid vgi --create-home --home-dir /home/vgi --shell /usr/sbin/nologin vgi
WORKDIR /app

COPY pyproject.toml README.md LICENSE ./
COPY vgi_ncaa_basketball ./vgi_ncaa_basketball
RUN python -m pip install --no-cache-dir '.[serve]'

USER vgi
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=3s --start-period=8s --retries=3 \
    CMD python -c "import os,urllib.request;urllib.request.urlopen(urllib.request.Request(f'http://127.0.0.1:{os.environ.get(\"PORT\",\"8000\")}/health',method='HEAD'),timeout=2)"

CMD ["sh", "-c", "exec vgi-ncaa-basketball-http --host 0.0.0.0 --port ${PORT:-8000} --log-format json"]
