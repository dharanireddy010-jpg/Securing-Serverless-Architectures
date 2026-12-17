
from flask import Flask, request, jsonify
import jwt
import datetime

app = Flask(__name__)
@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "healthy"}), 200

SECRET_KEY = "local-demo-secret-change-before-sharing"

# Generate a JWT token for demonstration
def generate_token():
    payload = {
        "user": "admin",
        "exp": datetime.datetime.now(datetime.timezone.utc)
        + datetime.timedelta(minutes=30)
    }

    return jwt.encode(payload, SECRET_KEY, algorithm="HS256")


# Verify JWT token
def verify_token(token):
    try:
        return jwt.decode(
            token,
            SECRET_KEY,
            algorithms=["HS256"]
        )
    except jwt.InvalidTokenError:
        return None


@app.route("/login", methods=["POST"])
def login():
    data = request.get_json(silent=True) or {}

    if data.get("username") == "admin" and data.get("password") == "demo123":
        return jsonify({
            "token": generate_token()
        }), 200

    return jsonify({"error": "Invalid credentials"}), 401


@app.route("/orders", methods=["GET"])
def get_orders():
    auth_header = request.headers.get("Authorization", "")

    if not auth_header.startswith("Bearer "):
        return jsonify({"error": "Token required"}), 401

    token = auth_header.split(" ", 1)[1]
    user = verify_token(token)

    if not user:
        return jsonify({"error": "Invalid or expired token"}), 401

    return jsonify({
        "message": "Access granted",
        "order_id": "ORD101",
        "product": "Laptop",
        "user": user["user"]
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=False)
