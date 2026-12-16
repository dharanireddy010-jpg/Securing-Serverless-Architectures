
import os
import sys

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "security")
)

from runtime_isolation import check_permission


def test_payment_can_access_secret():
    assert check_permission(
        "payment-function",
        "read_payment_secret"
    ) is True


def test_order_cannot_access_secret():
    assert check_permission(
        "order-function",
        "read_payment_secret"
    ) is False


def test_notification_cannot_access_secret():
    assert check_permission(
        "notification-function",
        "read_payment_secret"
    ) is False
