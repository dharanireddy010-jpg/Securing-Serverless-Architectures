
import sys
import os

sys.path.append(
    os.path.join(os.path.dirname(__file__), "..", "security")
)

from runtime_isolation import check_permission

print(
    "Payment secret access:",
    check_permission("payment-function", "read_payment_secret")
)

print(
    "Order secret access:",
    check_permission("order-function", "read_payment_secret")
)
