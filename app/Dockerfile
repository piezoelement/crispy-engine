FROM docker.io/library/python:3.9-alpine

WORKDIR /app

RUN pip install flask

COPY main.py .

EXPOSE 5000

CMD ["python", "main.py"]
