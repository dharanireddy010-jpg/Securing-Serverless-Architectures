
import os
import sys

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "security")
)

from api_gateway import app


def test_login_success():
    client = app.test_client()

    response = client.post(
        "/login",
        json={"username": "admin", "password": "demo123"}
    )

    assert response.status_code == 200
    assert "token" in response.get_json()


def test_login_failure():
    client = app.test_client()

    response = client.post(
        "/login",
        json={"username": "user", "password": "wrong"}
    )

    assert response.status_code == 401


def test_orders_without_token():
    client = app.test_client()

    response = client.get("/orders")

    assert response.status_code == 401


def test_orders_with_valid_token():
    client = app.test_client()

    login_response = client.post(
        "/login",
        json={"username": "admin", "password": "demo123"}
    )

    token = login_response.get_json()["token"]

    response = client.get(
        "/orders",
        headers={"Authorization": f"Bearer {token}"}
    )

    assert response.status_code == 200
    assert response.get_json()["user"] == "admin"

