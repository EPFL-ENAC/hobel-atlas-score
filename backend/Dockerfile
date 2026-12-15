# Both stages use Wolfi with the same python-3.13 package, so the venv of the builder
# works in the final image. The digest pins the content of the tag.
ARG WOLFI_BASE=cgr.dev/chainguard/wolfi-base@sha256:cfff18f50a493b2187d38f35387a4ba2c906ecbc9fc80c3434fdb526837ed063

FROM ${WOLFI_BASE} AS builder

# git fetches hobel-inperso-ieq from GitHub.
RUN apk add --no-cache python-3.13 uv git
ENV UV_PYTHON_DOWNLOADS=never

WORKDIR /app

COPY uv.lock pyproject.toml /app/
COPY api /app/api

RUN uv venv --python /usr/bin/python3.13 /app/.venv \
	&& uv pip install --python /app/.venv/bin/python --no-cache -e /app

FROM ${WOLFI_BASE}

# The Wolfi base lags its package repository: take every fixed package.
RUN apk upgrade --no-cache && apk add --no-cache python-3.13

WORKDIR /app

COPY --from=builder /app/.venv /app/.venv
COPY uv.lock pyproject.toml start.sh /app/
COPY api /app/api

ENV PATH="/app/.venv/bin:$PATH" \
	PYTHONUNBUFFERED=1

# Not root: uid 65532 (nonroot, home /home/nonroot).
USER 65532

ENTRYPOINT ["sh", "start.sh"]
