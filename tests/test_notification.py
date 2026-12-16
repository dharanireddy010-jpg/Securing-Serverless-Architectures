

import sys
import os
import json

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "notification-function")
)

from lambda_function import lambda_handler


def test_notification_function():
    response = lambda_handler({}, {})

    assert response["statusCode"] == 200

    notification = json.loads(response["body"])

    assert notification["notification_id"] == "NOT101"
    assert notification["order_id"] == "ORD101"
    assert notification["status"] == "Notification successful"

