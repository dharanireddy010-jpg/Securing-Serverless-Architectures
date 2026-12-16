
import os
import sys

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "security")
)

from zero_trust import authenticate_user


def test_valid_user():
    result = authenticate_user("admin", "demo123")

    assert result["authenticated"] is True
    assert result["message"] == "Access granted"


def test_invalid_user():
    result = authenticate_user("user", "wrong")

    assert result["authenticated"] is False
    assert result["message"] == "Access denied"
