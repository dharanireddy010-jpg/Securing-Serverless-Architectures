import json
import os
import boto3

def lambda_handler(event, context):
    notification = {
        "notification_id": "NOT101",
        "order_id": "ORD101",
        "message": "Your order confirmation has been sent",
        "status": "Notification successful"
    }

    event_bus_name = os.environ.get("EVENT_BUS_NAME")

    if event_bus_name:
        events_client = boto3.client("events")

        response = events_client.put_events(
            Entries=[
                {
                    "Source": "secure-serverless.notifications",
                    "DetailType": "NotificationSent",
                    "Detail": json.dumps(notification),
                    "EventBusName": event_bus_name
                }
            ]
        )

        if response.get("FailedEntryCount", 0) > 0:
            raise RuntimeError("Failed to publish notification event")

    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(notification)
    }
