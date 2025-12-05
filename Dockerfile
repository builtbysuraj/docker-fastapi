# 1. Update image to 3.13 to match your pyproject.toml requirement
FROM python:3.13-slim

# 2. Copy uv binary
COPY --from=ghcr.io/astral-sh/uv:0.8.9 /uv /uvx /bin/

# 3. Set working directory
WORKDIR /code

# 4. Copy project definitions
COPY pyproject.toml .
# If you have a uv.lock file, uncomment the next line:
# COPY uv.lock .

# 5. Create virtual environment and install dependencies
# --no-install-project: Installs only dependencies (fastapi, uvicorn), not your app code itself
RUN uv sync --no-install-project

# 6. CRITICAL: Add the virtual environment to the PATH
# This allows you to run 'uvicorn' directly without typing 'uv run'
ENV PATH="/code/.venv/bin:$PATH"

# 7. Copy your application code
COPY ./app ./app

# 8. Run the application
# Note: We use port 8080 to match your python script default
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8080"]

