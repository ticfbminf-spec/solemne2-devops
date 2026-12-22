import os

from flask import Flask, jsonify
from prometheus_flask_exporter import PrometheusMetrics

app = Flask(__name__)

# Expone /metrics con contadores y latencias de cada endpoint para Prometheus.
metrics = PrometheusMetrics(app)

# Versión desplegada: el pipeline la entrega como variable de entorno (SHA del commit).
APP_VERSION = os.getenv("APP_VERSION", "dev")
metrics.info("app_info", "Información de la aplicación", version=APP_VERSION)


@app.get("/")
def home():
    return "<h1>Servicio interno DevOps</h1><p>Aplicación operativa.</p>", 200


@app.get("/health")
@metrics.do_not_track()
def health():
    return jsonify(status="ok", version=APP_VERSION), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
x=1
