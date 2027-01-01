FROM python:3.12-slim

# Do not write .pyc files, and send logs straight to the container output.
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app
COPY app.py index.html ./

# Run as an unprivileged user, not root.
USER 10001:10001
EXPOSE 8080
CMD ["python", "app.py"]
