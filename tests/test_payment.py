
import os
import json
import importlib.util

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

path = os.path.join(BASE_DIR, "payment-function", "lambda_function.py")

spec = importlib.util.spec_from_file_location("payment_module", path)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

def test_payment_function():
    response = module.lambda_handler({}, {})

    assert response["statusCode"] == 200

    payment = json.loads(response["body"])

    assert payment["payment_id"] == "PAY101"
    assert payment["order_id"] == "ORD101"
    assert payment["amount"] == 50000
    assert payment["status"] == "Payment successful"
