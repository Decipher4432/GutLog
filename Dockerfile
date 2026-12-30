FROM python:3.12-alpine
WORKDIR /
COPY app.py /app.py
ENV GUTLOG_DB=/data/gutlog.db PORT=8080
VOLUME /data
EXPOSE 8080
CMD ["python3", "/app.py"]
