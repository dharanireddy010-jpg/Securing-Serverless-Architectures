
import sys
import os

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "security")
)

from zero_trust import authenticate_user

print("Valid user:", authenticate_user("admin", "demo123"))
print("Invalid user:", authenticate_user("user", "wrong"))
