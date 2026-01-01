FROM python:11-slim 

WORKDIR /app

COPY requirements.txt . 

RUN pip install --no-cache-dir requirements.txt 

COPY . . 

EXPOSE 8501

CMD ["streamlit", "main.py" ]