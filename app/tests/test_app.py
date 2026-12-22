import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from app import app  # noqa: E402


def test_home():
    client = app.test_client()
    response = client.get("/")
    assert response.status_code == 200


def test_health():
    client = app.test_client()
    response = client.get("/health")
    assert response.status_code == 200
    assert response.get_json()["status"] == "ok"


def test_health_informa_version():
    client = app.test_client()
    data = client.get("/health").get_json()
    assert "version" in data


def test_metrics_expone_contadores():
    client = app.test_client()
    client.get("/")
    response = client.get("/metrics")
    assert response.status_code == 200
    assert b"flask_http_request_total" in response.data


def test_ruta_inexistente_devuelve_404():
    client = app.test_client()
    response = client.get("/no-existe")
    assert response.status_code == 404
