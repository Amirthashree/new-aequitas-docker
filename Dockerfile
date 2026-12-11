# AEQUITAS Flask application container
# Python 3.13 matches the Python version indicated by the supplied project bytecode.
FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app/backend

# libgomp1 is required by some scientific Python runtime components.
RUN apt-get update \
    && apt-get install -y --no-install-recommends libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# requirements.txt has been normalized to UTF-8 in this integrated package.
COPY backend/requirements.txt ./requirements.txt
RUN python -m pip install --upgrade pip \
    && python -m pip install -r requirements.txt

# Keep the original backend modules and Chennai walking graph.
COPY backend/ ./
COPY frontend/ /app/frontend/

EXPOSE 5000

# One Gunicorn worker avoids duplicating any in-process scheduled work.
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "1", "--threads", "4", "--timeout", "120", "app:app"]
