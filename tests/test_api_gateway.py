
import sys
import os

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "security")
)

from api_gateway import app

client = app.test_client()

# Test 1: Login with valid credentials
login_response = client.post(
    "/login",
    json={"username": "admin", "password": "demo123"}
)

print("Login Status:", login_response.status_code)

token = login_response.get_json()["token"]

# Test 2: Access orders without a token
response1 = client.get("/orders")
print("Without Token:", response1.status_code)
print("Response:", response1.get_json())

# Test 3: Access orders with a valid token
response2 = client.get(
    "/orders",
    headers={"Authorization": "Bearer " + token}
)

print("With Valid Token:", response2.status_code)
print("Response:", response2.get_json())
