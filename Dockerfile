# -------- Builder stage --------
FROM python:3.11-alpine AS builder 
WORKDIR /app

# needed for psycopg2 + healthcheck tool
RUN apk add --no-cache gcc musl-dev libpq-dev wget

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# -------- Runtime stage --------
FROM python:3.11-alpine
WORKDIR /app

RUN apk add --no-cache libpq curl

# copy installed packagse from builder
COPY --from=builder /usr/local /usr/local

# copy app code
COPY flask_app.py .
COPY static ./static

# non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

HEALTHCHECK --interval=10s --timeout=3s --retries=5 \
  CMD curl -fsS http://localhost:8000/api/health >/dev/null || exit 1

CMD ["gunicorn", "-w", "2", "-b", "0.0.0.0:8000", "flask_app:app"]
