
import os
import json
import importlib.util

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def load_function(folder):
    path = os.path.join(BASE_DIR, folder, "lambda_function.py")

    spec = importlib.util.spec_from_file_location(
        folder.replace("-", "_"), path
    )

    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)

    return module.lambda_handler


order_handler = load_function("order-function")
payment_handler = load_function("payment-function")
notification_handler = load_function("notification-function")

order = order_handler({}, {})
payment = payment_handler({}, {})
notification = notification_handler({}, {})

print("ORDER:", json.loads(order["body"]))
print("PAYMENT:", json.loads(payment["body"]))
print("NOTIFICATION:", json.loads(notification["body"]))

print("\nAll three functions executed successfully!")
