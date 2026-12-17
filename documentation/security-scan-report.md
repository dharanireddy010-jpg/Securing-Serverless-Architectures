
# Security Scan Report
## Project: Securing Serverless Architectures

### 1. Overview
Trivy was used to scan the project for:
- Dependency vulnerabilities
- Dockerfile misconfigurations
- Exposed secrets

### 2. Initial Scan Findings

The initial scan identified:

| Finding | Severity | Status |
|---|---|---|
| Missing non-root USER | HIGH | Fixed |
| Missing HEALTHCHECK | LOW | Addressed in main Dockerfile |
| Missing HEALTHCHECK in function images | LOW | Documented limitation |

### 3. Security Improvements

- Added a non-root Docker user named appuser.
- Added a health endpoint to the Flask API.
- Configured Docker HEALTHCHECK.
- Verified dependency vulnerabilities using Trivy.
- Configured automated Trivy scanning through GitHub Actions.

### 4. Final Verification

- Main container runs as a non-root user.
- Docker health endpoint returns healthy.
- JWT authentication works.
- Protected API access works.
- Python Security Tests workflow passed.
- Trivy Security Scan workflow passed.

### 5. Remaining Considerations

The three short-lived function containers do not use HEALTHCHECK because they execute their tasks and exit.

The GitHub Actions Trivy workflow currently fails only on HIGH and CRITICAL findings. A successful workflow does not mean every possible LOW finding is absent.

### 6. Tools Used

- Python
- Flask
- PyJWT
- Docker
- Trivy
- Git and GitHub
- GitHub Actions
- Pytest

### 7. Conclusion

This project demonstrates security principles for serverless architectures through local simulations, container security controls, automated testing, and vulnerability scanning.

It is a local portfolio implementation and is not deployed to AWS.
