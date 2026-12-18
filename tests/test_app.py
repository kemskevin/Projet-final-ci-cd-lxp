import pytest
from app import app


@pytest.fixture
def client():
    app.config["TESTING"] = True

    with app.test_client() as client:
        yield client


def test_home(client):
    response = client.get("/")

    assert response.status_code == 200
    assert b"Bienvenue sur notre Application Web DevOps" in response.data


def test_health(client):
    response = client.get("/health")

    assert response.status_code == 200
    assert response.get_json() == {"status": "ok"}


def test_calculate_average(client):
    response = client.post(
        "/api/average",
        json={"values": [11, -11, 10, 20]}
    )

    assert response.status_code == 200
    assert response.get_json() == {"average": 7.5}


def test_calculate_average_empty_list(client):
    response = client.post(
        "/api/average",
        json={"values": []}
    )

    assert response.status_code == 400


def test_calculate_average_invalid_values(client):
    response = client.post(
        "/api/average",
        json={"values": [10, "abc", 20]}
    )

    assert response.status_code == 400


def test_calculate_average_invalid_json(client):
    response = client.post(
        "/api/average",
        data="invalid json",
        content_type="application/json"
    )

    assert response.status_code == 400
    
def test_home_version(client):
    response = client.get("/")

    assert response.status_code == 200
    assert b"Version 3.0" in response.data
    
def test_home_technologies(client):
    response = client.get("/")

    assert response.status_code == 200

    technologies = [
        b"GitHub Actions",
        b"Microsoft Azure",
        b"Docker",
        b"Ansible",
        b"Terraform",
        b"Pytest"
    ]

    for technology in technologies:
        assert technology in response.data