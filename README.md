
# Securing Serverless Architectures

A Python-based project demonstrating security principles for serverless architectures through local simulations.

## Project Overview

This project demonstrates three important security concepts:

1. Zero Trust Security
2. Secrets Management
3. Runtime Isolation

It uses Python, Flask and JWT authentication to simulate a serverless application locally.

## Architecture

See [Project Architecture](documentation/architecture.md) for the architecture diagram.

## Technologies Used

- Python
- Flask
- PyJWT
- Git
- GitHub
- Visual Studio Code

## Project Structure

```text
Secure-Serverless-Project/
│
├── order-function/
├── payment-function/
├── notification-function/
├── security/
│   ├── api_gateway.py
│   ├── zero_trust.py
│   ├── secrets_demo.py
│   └── runtime_isolation.py
│
├── tests/
├── documentation/
│   ├── README.md
│   └── architecture.md
│
├── .gitignore
└── README.md
```

## Security Features

### 1. Zero Trust
Verifies user credentials before allowing access.

### 2. Secrets Management
Demonstrates retrieving secrets using environment variables and secure input.

### 3. Runtime Isolation
Simulates separate permissions for Order, Payment and Notification functions.

### 4. JWT Authentication
Protects API endpoints using JSON Web Tokens.

## Installation and Execution

Clone the repository:

```bash
git clone https://github.com/dharanireddy010-jpg/Securing-Serverless-Architectures.git
```

Navigate into the project:

```bash
cd Securing-Serverless-Architectures
```

Install dependencies:

```bash
py -m pip install Flask PyJWT
```

Run the API:

```bash
py security/api_gateway.py
```

Run the integration test:

```bash
py tests/test_all_functions.py
```

## Testing

The project includes individual tests for:
- Order Function
- Payment Function
- Notification Function
- Zero Trust Authentication
- Runtime Permission Simulation
- JWT Authentication

## Project Limitations

This is a local simulation. It has not been deployed to AWS. The permission and isolation mechanisms demonstrate concepts and do not provide actual AWS IAM enforcement or infrastructure-level runtime isolation.

## Future Enhancements

- AWS Lambda deployment
- AWS API Gateway integration
- Amazon Cognito authentication
- AWS Secrets Manager integration
- IAM least-privilege policies
- CloudWatch monitoring

## Author

Project developed as an academic Cloud and DevOps security project.
