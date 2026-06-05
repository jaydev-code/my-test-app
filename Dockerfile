FROM python:3.11-slim 

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt --no-cache-dir

RUN useradd -m -u 1000 userapp

USER userapp

COPY app.py .

EXPOSE 5000

CMD ["python3","app.py"]
