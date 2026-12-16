# Securing Serverless Architectures – System Architecture

## Architecture Overview

The project demonstrates a locally simulated serverless application with JWT authentication and three independently containerized functions.

## Architecture Diagram

```mermaid
flowchart TD
    A[User] --> B[Flask API Gateway]
    B --> C[JWT Authentication]

    C -->|Valid Token| D[Protected API]

    D --> E[Order Function]
    D --> F[Payment Function]
    D --> G[Notification Function]

    E --> H[Order Docker Container]
    F --> I[Payment Docker Container]
    G --> J[Notification Docker Container]

    K[Secrets Management Demo] --> F
    L[Runtime Permission Simulation] --> E
    L --> F
    L --> G

    H --> M[Non-root User]
    I --> N[Non-root User]
    J --> O[Non-root User]

    M --> P[Container Security Controls]
    N --> P
    O --> P

    P --> Q[Read-only Filesystem]
    P --> R[CPU and Memory Limits]
    P --> S[Network Isolation]
```

## Security Principles

### 1. Zero Trust
JWT authentication verifies users before allowing access to protected API endpoints.

### 2. Secrets Management
A local environment-variable demonstration illustrates separating sensitive configuration from application code.

### 3. Runtime Isolation
Separate Docker images and container security restrictions demonstrate independent execution and reduced privileges.

## Implementation Scope

This is a local Python and Docker implementation. AWS services such as Lambda, API Gateway, Cognito, Secrets Manager, and IAM are proposed future integrations, not deployed components.