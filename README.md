# Automated CI/CD Pipeline for Containerized Web App

![CI/CD Pipeline](https://github.com/AswinKumar23/azure-cicd-docker-pipeline/actions/workflows/ci-cd.yml/badge.svg)

An automated Continuous Integration and Continuous Delivery (CI/CD) pipeline built with **GitHub Actions**, **Docker**, and **Azure Container Registry (ACR)** for a lightweight Node.js web application.

---

## Architecture & Pipeline Flow

Every push or pull request to the `main` branch automatically triggers the workflow (`.github/workflows/ci-cd.yml`):

```text
Developer Push (main)
       │
       ▼
GitHub Actions Runner (ubuntu-latest)
 ├── 1. Checkout Source Code
 ├── 2. Run Automated Tests (npm test)
 ├── 3. Build Multi-Stage Docker Image (node:20-alpine)
 ├── 4. Smoke Test Container (/health endpoint check)
 └── 5. Authenticate & Push Versioned Image to Azure Container Registry (ACR)
