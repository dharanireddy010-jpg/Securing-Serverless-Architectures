
# Project Architecture

```mermaid
flowchart TD
    A["User"] --> B["Flask API Gateway"]
    B --> C["JWT Authentication"]

    C -->|Valid Token| D["Local Application"]

    D --> E["Order Function"]
    D --> F["Payment Function"]
    D --> G["Notification Function"]

    F --> H["Secrets Management Demo"]

    I["Zero Trust Authentication"] --> C
    J["Runtime Permission Simulation"] --> E
    J --> F
    J --> G

    E --> K["Test Results"]
    F --> K
    G --> K
```

