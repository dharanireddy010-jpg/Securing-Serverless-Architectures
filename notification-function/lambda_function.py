
import json

def lambda_handler(event, context):
    notification = {
        "notification_id": "NOT101",
        "order_id": "ORD101",
        "message": "Your order confirmation has been sent",
        "status": "Notification successful"
    }

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(notification)
    }
