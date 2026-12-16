# Usar una imagen base ligera con Python
FROM python:3.14-slim-bookworm

# Solo el runtime de Java (headless) que necesita tabula-py, no el JDK completo
RUN apt-get update \
    && apt-get install -y --no-install-recommends openjdk-17-jre-headless \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /code

COPY ./requirements.txt /code/requirements.txt

RUN pip install --no-cache-dir --upgrade -r /code/requirements.txt

COPY ./app /code/app

CMD ["fastapi", "run", "app/main.py", "--proxy-headers", "--port", "80", "--workers", "1"]
