FROM python:3.7

RUN apt update -y && apt upgrade -y 
RUN apt install libgl1-mesa-dev fish -y

WORKDIR /app

COPY ./requirements.txt .

RUN pip install -r ./requirements.txt

COPY . .
# This is needed for some reason
ENV PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python 

CMD ["python", "main.py"]
