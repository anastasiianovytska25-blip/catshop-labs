import os
import time

import requests

BASE = os.environ.get("QA_BASE_URL", "http://localhost:8080")


def test_ready_uses_postgres():
    response = requests.get(f"{BASE}/ready", timeout=5)
    assert response.status_code == 200
    assert response.json() == {"ready": True, "store": "postgres"}


def test_visits_are_written_to_postgres():
    response = requests.get(f"{BASE}/visits", timeout=5)
    assert response.status_code == 200
    assert response.json()["store"] == "postgres"
    assert isinstance(response.json()["visits"], int)


def test_post_to_health_is_405():
    assert requests.post(f"{BASE}/health", timeout=5).status_code == 405


def test_price_answers_within_the_partner_timeout():
    start = time.monotonic()
    requests.get(f"{BASE}/price/MK-II", timeout=10)
    assert time.monotonic() - start < 5
