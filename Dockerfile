FROM python:3.14-alpine AS builder

WORKDIR /app
COPY pyproject.toml .
COPY src ./src/
RUN pip install --no-cache-dir .

FROM python:3.14-alpine AS runtime

WORKDIR /app
COPY --from=builder /usr/local/ /usr/local/
ENTRYPOINT ["ezpzcv"]
