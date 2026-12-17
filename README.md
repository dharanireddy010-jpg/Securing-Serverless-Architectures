# Securing Serverless Architectures

A hands-on security project demonstrating Zero Trust authentication, secrets management, and runtime isolation using Python, Flask, JWT, and Docker.

## Project Overview

This project explores security practices used in serverless architectures by implementing a local simulation of an application containing three independent functions:

- **Order Function** – Handles order creation.
- **Payment Function** – Simulates payment processing.
- **Notification Function** – Simulates order notifications.

The project focuses on three core security principles:

1. Zero Trust Security
2. Secrets Management
3. Runtime Isolation

It also demonstrates JWT-based authentication, Docker containerization, and automated testing.

## Architecture

The application uses a Flask-based API gateway simulation with JWT authentication to protect access to application endpoints.

The three application functions are packaged into separate Docker images to demonstrate independent execution and container-level security controls.

See [Project Architecture](documentation/architecture.md) for the architecture diagram.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Application development |
| Flask | REST API |
| PyJWT | JWT authentication |
| Docker | Containerization and runtime security |
| pytest | Automated testing |
| Git | Version control |
| GitHub | Source code management |
| GitHub Actions | Continuous Integration and automated security scanning |
| Trivy | Vulnerability, misconfiguration, and secret scanning |

## Project Structure

```text
Secure-Serverless-Project/
│
├── order-function/
│   └── lambda_function.py
│
├── payment-function/
│   └── lambda_function.py
│
├── notification-function/
│   └── lambda_function.py
│
├── security/
│   ├── api_gateway.py
│   ├── zero_trust.py
│   ├── secrets_demo.py
│   └── runtime_isolation.py
│
├── docker/
│   ├── Dockerfile.order
│   ├── Dockerfile.payment
│   └── Dockerfile.notification
│
├── tests/
│
├── documentation/
│   ├── README.md
│   └── architecture.md
│
├── Dockerfile
├── .dockerignore
├── .gitignore
├── requirements.txt
└── README.md
```

## Security Features

### 1. Zero Trust Authentication

- Validates user credentials before granting access.
- Uses JWT tokens for authenticated API requests.
- Rejects requests without valid authentication tokens.
- Protects the orders endpoint.

### 2. Secrets Management

- Demonstrates retrieving sensitive configuration through environment variables.
- Keeps the payment secret separate from application code in the local demonstration.
- Illustrates the principle of limiting access to sensitive information.

### 3. Runtime Isolation

- Packages Order, Payment, and Notification functions into separate Docker images.
- Runs containers using a non-root user.
- Uses read-only filesystem protection.
- Applies CPU and memory limits.
- Tests containers with network access disabled.

### 4. Automated Testing

Uses pytest to validate:

- Order, Payment, and Notification functions.
- Valid and invalid user authentication.
- Runtime permission restrictions.
- JWT login and protected API access.

**Current test result: 12 tests passed.**
## CI/CD and Security Scanning

GitHub Actions automates project validation whenever code is pushed to the main branch or a pull request is created.

- **Python Security Tests:** Runs automated pytest tests.
- **Trivy Security Scan:** Scans the repository for vulnerabilities, misconfigurations, and exposed secrets.

The Trivy workflow is configured to fail on HIGH and CRITICAL findings.

## Docker Implementation

Build the three function images from the project root:

```bash
docker build -f docker/Dockerfile.order -t order-function .
docker build -f docker/Dockerfile.payment -t payment-function .
docker build -f docker/Dockerfile.notification -t notification-function .
```

Run the individual functions:

```bash
docker run --rm order-function
docker run --rm payment-function
docker run --rm notification-function
```

Run with additional security restrictions:

```bash
docker run --rm --network none --read-only --memory=128m --cpus=0.5 order-function
```

The same restrictions were tested successfully for the Payment and Notification functions.

### Running with Docker Compose

Build and start the application:

```bash
docker compose up -d --build
```

Check container status:

```bash
docker compose ps
```

Access the API at:

http://localhost:5002

Stop the application:

```bash
docker compose down
```

Docker Compose simplifies building, starting, and managing the application container.

The Compose-managed application was tested successfully with JWT authentication, protected API access, and non-root container execution.


## Installation and Execution

### 1. Clone the repository

```bash
git clone https://github.com/dharanireddy010-jpg/Securing-Serverless-Architectures.git
```

### 2. Navigate into the project

```bash
cd Securing-Serverless-Architectures
```

### 3. Install dependencies

```bash
py -m pip install -r requirements.txt
```

### 4. Run the Flask API

```bash
py security/api_gateway.py
```

The local API runs at:

`http://127.0.0.1:5000`

### 5. Run automated tests

```bash
py -m pytest -v
```
## Security Scan Documentation

See [Security Scan Report](documentation/security-scan-report.md)
for details about identified findings, remediation, and verification.
## Security Scan Documentation

See the [Security Scan Report](documentation/security-scan-report.md) for details about identified findings, fixes, and final verification.
## Project Limitations

This project is currently implemented and tested locally using Python, Flask, and Docker.

- It has not been deployed to AWS.
- Flask and JWT simulate API Gateway and authentication concepts; they are not actual AWS API Gateway or Cognito services.
- Environment variables demonstrate local secrets configuration, not AWS Secrets Manager.
- The permission simulation does not enforce actual AWS IAM policies.
- Docker containers demonstrate local process and filesystem isolation controls, not AWS Lambda's managed runtime isolation.
- The payment function is a dummy simulation and does not process real transactions.
- Demo credentials and JWT secrets are not suitable for production use.

## Future Enhancements

- Deploy functions using AWS Lambda.
- Integrate Amazon API Gateway.
- Implement Amazon Cognito authentication.
- Integrate AWS Secrets Manager.
- Configure IAM least-privilege policies.
- Add CloudWatch monitoring and logging.
- Implement CI/CD automation using GitHub Actions.

## Author

Developed as an independent personal portfolio project to explore Cloud, DevOps, and application security concepts.
### 5. CI/CD and Security Scanning

GitHub Actions automates project validation whenever code is pushed to the main branch or a pull request is created.

- Python Security Tests: Runs automated pytest tests.
- Trivy Security Scan: Scans the repository for vulnerabilities, misconfigurations, and exposed secrets.

The Trivy workflow is configured to fail on HIGH and CRITICAL findings.