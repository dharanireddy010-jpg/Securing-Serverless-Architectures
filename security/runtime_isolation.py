
functions = {
    "order-function": {
        "permissions": ["create_order"]
    },
    "payment-function": {
        "permissions": ["process_payment", "read_payment_secret"]
    },
    "notification-function": {
        "permissions": ["send_notification"]
    }
}

def check_permission(function_name, permission):

    if function_name not in functions:
        return False

    return permission in functions[function_name]["permissions"]


if __name__ == "__main__":

    print(
        "Payment can read secret:",
        check_permission("payment-function", "read_payment_secret")
    )

    print(
        "Order can read secret:",
        check_permission("order-function", "read_payment_secret")
    )
