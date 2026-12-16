
import os

def get_payment_secret():
    payment_secret = os.environ.get(
        "PAYMENT_SECRET",
        "demo-payment-secret"
    )

    return payment_secret

if __name__ == "__main__":
    print("Payment secret retrieved successfully.")
