
import sys
import os
import json

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "notification-function")
)

from lambda_function import lambda_handler

response = lambda_handler({}, {})

print("Status Code:", response["statusCode"])
print("Response:", json.loads(response["body"]))
