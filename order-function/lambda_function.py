import json

def lambda_handler(event, context):
    order = {
        "order_id": "ORD101",
        "product": "Laptop",
        "status": "Order received",
        "message": "Order created successfully"
    }

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(order)
    }