From python:3.9-slim

WORKDIR /main

COPY requirements.txt requirements.txt

RUN pip install -r requirements.txt
RUN apt-get update -y
RUN apt-get install -y sqlite3


COPY . .

EXPOSE 5000

CMD [ "python" , "main.py" ]
