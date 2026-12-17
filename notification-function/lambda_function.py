
import json
import os
import boto3

# AWS EventBridge client
events_client = boto3.client("events")

def lambda_handler(event, context):
    order = {
        "order_id": "ORD101",
        "product": "Laptop",
        "status": "Order received",
        "message": "Order created successfully"
    }

    # Publish event when running with AWS configuration
    event_bus_name = os.environ.get("EVENT_BUS_NAME")

    if event_bus_name:
        response = events_client.put_events(
            Entries=[
                {
                    "Source": "secure-serverless.orders",
                    "DetailType": "OrderCreated",
                    "Detail": json.dumps(order),
                    "EventBusName": event_bus_name
                }
            ]
        )

        if response.get("FailedEntryCount", 0) > 0:
            raise RuntimeError("Failed to publish order event")

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(order)
    }
