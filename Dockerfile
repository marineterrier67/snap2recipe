FROM python:3.13-slim
ENV PYTHONUNBUFFERED=1 GRADIO_ANALYTICS_ENABLED=False
RUN pip install --no-cache-dir huggingface_hub \
 && python -c "from huggingface_hub import snapshot_download; snapshot_download('marinettet67/snap2recipe-app', local_dir='/app')" \
 && pip install --no-cache-dir -r /app/requirements.txt
WORKDIR /app
CMD ["python", "app.py"]
