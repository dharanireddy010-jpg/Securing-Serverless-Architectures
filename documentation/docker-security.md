# Docker Runtime Security

## Overview

This document describes the container security controls implemented in the Securing Serverless Architectures project.

The Order, Payment, and Notification functions are packaged into separate Docker images.

## Security Controls

### 1. Non-root Execution

All three containers run using a dedicated `appuser` instead of the root user.

Verification:

```bash
docker run --rm --entrypoint id order-function
docker run --rm --entrypoint id payment-function
docker run --rm --entrypoint id notification-function
```

### 2. Read-only Filesystem

Containers are tested with read-only filesystem protection.

```bash
docker run --rm --read-only order-function
```

### 3. Resource Restrictions

Each function is tested with a memory limit of 128 MB and a CPU limit of 0.5.

```bash
docker run --rm --memory=128m --cpus=0.5 order-function
```

### 4. Network Isolation

The containers are tested without network access.

```bash
docker run --rm --network none order-function
```

## Verification Results

| Security Control | Result |
|---|---|
| Non-root execution | Passed |
| Read-only filesystem | Passed |
| Memory restriction | Passed |
| CPU restriction | Passed |
| Network isolation | Passed |

All three function containers successfully executed under the tested security restrictions.

## Scope and Limitations

These controls demonstrate local Docker container security. They do not represent actual AWS Lambda runtime isolation, AWS IAM enforcement, or production deployment.
