# Ekart — Spring Boot Shopping Cart

![Type: Legacy full-stack demo](https://img.shields.io/badge/Type-Legacy%20full--stack%20demo-305B82?style=flat-square) ![Stack: Java](https://img.shields.io/badge/Stack-Java-475569?style=flat-square) ![Stack: Spring Boot](https://img.shields.io/badge/Stack-Spring%20Boot-475569?style=flat-square) ![Stack: Thymeleaf](https://img.shields.io/badge/Stack-Thymeleaf-475569?style=flat-square) ![Stack: H2](https://img.shields.io/badge/Stack-H2-475569?style=flat-square) ![Stack: Docker](https://img.shields.io/badge/Stack-Docker-475569?style=flat-square) ![Stack: Kubernetes](https://img.shields.io/badge/Stack-Kubernetes-475569?style=flat-square)

> A shopping-cart demo with registration/login, product browsing, session-based cart and transactional checkout. Uses Spring Boot 1.5.3, Spring Security, JPA, Thymeleaf and an in-memory H2 database.

## Why this repository exists

Demonstrates how a Java web app, persistent-domain model, container packaging and Kubernetes exposure fit together in a deployment lifecycle.

## Architecture / workflow

```mermaid
flowchart LR
    A[Browser] --> B[Spring Boot and Thymeleaf]
    B --> C[Service and JPA]
    C --> D[H2]
    E[Maven build] --> F[Docker image]
    F --> G[Kubernetes Service and Deployment]
```

## Technology stack

- Java
- Spring Boot
- Thymeleaf
- H2
- Docker
- Kubernetes

## Repository guide

| File or directory | What it contains |
| :--- | :--- |
| [`src`](src) | Application source |
| [`pom.xml`](pom.xml) | Maven build |
| [`docker/Dockerfile`](docker/Dockerfile) | Container recipe |
| [`scripts`](scripts) | Helper scripts |
| [`deploymentservice.yml`](deploymentservice.yml) | Kubernetes deployment and service |
| [`LICENSE`](LICENSE) | Original license |

## Getting started

Use a compatible Java 8/Maven environment for this historical project. Set an admin password for your own local test environment. Never commit the password or expose this legacy demo to the internet.

```bash
read -rsp 'Local admin password: ' SHOPPING_CART_ADMIN_PASSWORD; echo
export SHOPPING_CART_ADMIN_PASSWORD
mvn -B clean package
mvn spring-boot:run
```

The existing app configuration documents port 8070; open `http://localhost:8070/home` after a successful start. For Kubernetes, review `deploymentservice.yml`, replace its preconfigured image with an image you built and control, and test in an isolated namespace.

## Status & limitations

Demo-only, not production-ready. Framework dependencies are old. Verify the build, security configuration and container image before exposing the app.

## Attribution

Restored public fork of [Ekart](https://github.com/shivarajkonnur45/Ekart). Original commit history, upstream contributors, and any existing license remain intact. This README summarizes the checked-out materials; it does not claim sole authorship or production deployment.

---

[Repository directory and engineering profile](https://github.com/shivarajknr1997-hub)
