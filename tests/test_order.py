
import os
import json
import importlib.util

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

path = os.path.join(BASE_DIR, "order-function", "lambda_function.py")

spec = importlib.util.spec_from_file_location("order_module", path)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

def test_order_function():
    response = module.lambda_handler({}, {})

    assert response["statusCode"] == 200

    order = json.loads(response["body"])

    assert order["order_id"] == "ORD101"
    assert order["product"] == "Laptop"
    assert order["status"] == "Order received"
