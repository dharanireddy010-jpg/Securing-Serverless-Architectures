# Securing Serverless Architectures

A hands-on cloud security portfolio project demonstrating Zero Trust authentication, secrets management, runtime isolation, and secure application design using Python, Flask, JWT, Docker, Terraform, and automated security scanning.

## Project Overview

This project explores security principles used in serverless architectures through a locally implemented simulation of an application containing three independent functions:

- **Order Function** – Handles order creation.
- **Payment Function** – Simulates payment processing.
- **Notification Function** – Simulates order notifications.

The project demonstrates how security controls can be applied to individual application components, API access, sensitive configuration, and container execution.

### Core Security Principles

1. Zero Trust Security
2. Secrets Management
3. Runtime Isolation

Additional features include JWT authentication, Docker containerization, infrastructure as code, automated testing, and CI security scanning.

## Architecture

The application uses a Flask-based API Gateway simulation with JWT authentication to protect API endpoints.

The three application functions demonstrate independent application components. Docker provides containerization and runtime security controls, while Terraform configuration defines the planned AWS infrastructure.

See [Project Architecture](documentation/architecture.md) for the architecture diagram.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Application development |
| Flask | REST API and API Gateway simulation |
| PyJWT | JWT authentication |
| Docker | Containerization and runtime security |
| Docker Compose | Container orchestration |
| Terraform | Infrastructure as Code |
| AWS | Planned cloud deployment |
| pytest | Automated testing |
| Git | Version control |
| GitHub | Source code management |
| GitHub Actions | Continuous Integration |
| Trivy | Vulnerability, misconfiguration, and secret scanning |

## Project Structure

```text
Securing-Serverless-Architectures/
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
├── infrastructure/
│   └── terraform/
│
├── tests/
│
├── documentation/
│   ├── README.md
│   ├── architecture.md
│   └── security-scan-report.md
│
├── .github/
│   └── workflows/
│
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .gitignore
├── requirements.txt
├── pytest.ini
├── LICENSE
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
- Keeps sensitive payment configuration separate from application code in the local demonstration.
- Illustrates the principle of limiting access to sensitive information.

### 3. Runtime Isolation

- Demonstrates independent execution of Order, Payment, and Notification functions.
- Uses non-root container execution.
- Applies read-only filesystem protection.
- Applies CPU and memory limits.
- Demonstrates restricted container network access.

### 4. Automated Testing

Uses pytest to validate:

- Order, Payment, and Notification functions.
- Valid and invalid user authentication.
- Runtime permission restrictions.
- JWT login and protected API access.

**Latest local test result: 12 tests passed.**

## Docker Implementation

Build the individual function images from the project root:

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

Example of running a container with additional restrictions:

```bash
docker run --rm --network none --read-only --memory=128m --cpus=0.5 order-function
```

### Running with Docker Compose

Build and start the API Gateway container:

```bash
docker compose up -d --build
```

Check container status:

```bash
docker compose ps
```

Check the health endpoint:

```text
http://localhost:5002/health
```

Stop the application:

```bash
docker compose down
```

The Compose configuration applies additional container security controls, including a read-only filesystem, dropped Linux capabilities, resource limits, and `no-new-privileges`.

## Installation and Execution

### 1. Clone the repository

```bash
git clone https://github.com/dharanireddy010-jpg/Securing-Serverless-Architectures.git
```

### 2. Navigate into the project

```bash
cd Securing-Serverless-Architectures
```

### 3. Create a virtual environment

```bash
py -m venv .venv
```

### 4. Activate the environment (Windows PowerShell)

```powershell
.\.venv\Scripts\Activate.ps1
```

### 5. Install dependencies

```bash
py -m pip install -r requirements.txt
```

### 6. Run the Flask API

```bash
py security/api_gateway.py
```

The local API runs at:

```text
http://127.0.0.1:5000
```

### 7. Run automated tests

```bash
py -m pytest -v
```

## API Endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/health` | Check API health |
| POST | `/login` | Authenticate and obtain a JWT |
| GET | `/orders` | Access protected order information |

The `/orders` endpoint requires a valid Bearer token.

## CI/CD and Security Scanning

GitHub Actions automatically runs workflows when code is pushed to the `main` branch or a pull request is created.

### Python Security Tests

- Installs project dependencies.
- Runs automated pytest tests.
- Checks application functionality.

### Trivy Security Scan

- Scans the repository for vulnerabilities.
- Checks infrastructure and configuration for misconfigurations.
- Scans for exposed secrets.
- Fails the workflow on HIGH and CRITICAL findings.

**Latest verified GitHub Actions results:**

| Workflow | Latest Run | Status |
|---|---:|---|
| Python Security Tests | #10 | Passed |
| Trivy Security Scan | #7 | Passed |

## Terraform Infrastructure

The `infrastructure/terraform/` directory contains infrastructure definitions for the planned AWS deployment.

The configuration includes resources for:

- AWS Lambda
- API Gateway
- Amazon S3
- Amazon DynamoDB
- Amazon SQS
- Amazon EventBridge
- AWS IAM
- Amazon Cognito
- CloudWatch monitoring
- AWS KMS encryption
- Budget alerts

The Terraform configuration has passed formatting and validation checks.

**Deployment status:** AWS deployment is currently postponed. The project is implemented and tested locally; AWS resources have not been deployed.

## Security Scan Documentation

See the [Security Scan Report](documentation/security-scan-report.md) for details about security findings, remediation, and verification.

## Project Limitations

This project is currently implemented and tested locally using Python, Flask, and Docker.

- It has not been deployed to AWS.
- Flask and JWT simulate API Gateway and authentication concepts; they are not actual AWS API Gateway or Cognito services.
- Environment variables demonstrate local secrets configuration, not AWS Secrets Manager.
- The permission simulation does not enforce actual AWS IAM policies.
- Docker demonstrates local container isolation, not AWS Lambda's managed runtime isolation.
- The payment function is a dummy simulation and does not process real transactions.
- Demo credentials and JWT secrets are not suitable for production use.

## Future Enhancements

- Deploy functions using AWS Lambda.
- Integrate Amazon API Gateway.
- Implement Amazon Cognito authentication.
- Integrate AWS Secrets Manager.
- Configure IAM least-privilege policies.
- Add CloudWatch monitoring and logging.
- Implement and test a cloud deployment pipeline using GitHub Actions.

## Author

Developed as an independent, individual portfolio project to explore Cloud Computing, DevOps, Serverless Architecture, and Application Security.

**GitHub Repository:** [Securing Serverless Architectures](https://github.com/dharanireddy010-jpg/Securing-Serverless-Architectures)