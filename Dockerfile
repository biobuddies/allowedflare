FROM node:24-bookworm-slim

ENV PATH="/srv/.venv/bin:/srv/node_modules/.bin:$PATH"
ENV PYTHONUNBUFFERED=1
ENV UV_COMPILE_BYTECODE=1
ENV UV_LINK_MODE=copy

WORKDIR /srv

# git for hadolint-py
# hadolint ignore=DL3008
RUN apt-get update \
    && apt-get install --no-install-recommends --yes ca-certificates git \
    && rm -rf /var/lib/apt/lists/*

# dup .config/mise.toml tools.uv
COPY --from=ghcr.io/astral-sh/uv:0.12.5 /uv /usr/local/bin/

COPY package.json package-lock.json requirements.txt ./
RUN npm clean-install --no-audit --no-fund \
    && uv venv --python=3.12 \
    && uv pip sync requirements.txt

COPY . ./

ARG STATIC_URL=/static/
ENV STATIC_URL=$STATIC_URL
RUN python -m manage collectstatic --no-input

EXPOSE 8001
