FROM ubuntu:20.04

RUN apt-get update

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get install -y wget python3.9 python3.9-dev python3.9-venv python3-pip python3-wheel build-essential && \
   rm -rf /var/lib/apt/lists/*

RUN pip3 install --upgrade setuptools

COPY src ./src/

COPY requirements.txt .

RUN pip3 install -r requirements.txt

CMD ["python3", "./src/app.py"]
