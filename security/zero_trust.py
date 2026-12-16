
def authenticate_user(username, password):

    # Demo credentials only
    valid_username = "admin"
    valid_password = "demo123"

    if username == valid_username and password == valid_password:
        return {
            "authenticated": True,
            "message": "Access granted"
        }

    return {
        "authenticated": False,
        "message": "Access denied"
    }


if __name__ == "__main__":

    result = authenticate_user("admin", "demo123")
    print(result)

    result = authenticate_user("user", "wrong")
    print(result)
