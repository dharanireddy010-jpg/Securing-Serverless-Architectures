
import json

def lambda_handler(event, context):
    payment = {
        "payment_id": "PAY101",
        "order_id": "ORD101",
        "amount": 50000,
        "status": "Payment successful",
        "message": "Payment processed successfully"
    }

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(payment)
    }