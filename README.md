# DevOps Task API

Proyecto DevOps completo que integra una API Node.js con Docker, Terraform, Kubernetes, CI/CD, seguridad y monitoreo.

## Tecnologías

- Node.js 22
- Express
- Jest / Supertest
- Helmet
- prom-client
- Docker
- GitHub Actions
- GitHub Container Registry (GHCR)
- Terraform
- Kubernetes / K3s
- Traefik
- Prometheus
- Grafana
- GitHub CodeQL
- OWASP ZAP

## Arquitectura

`	ext
GitHub
   |
   v
GitHub Actions
   |
   +--> Tests
   |
   +--> SAST - CodeQL
   |
   +--> Terraform Validate / Plan
   |
   +--> Docker Build
   |
   +--> GHCR
   |
   +--> Kubernetes Deploy
            |
            +--> Deployment
            +--> Service
            +--> Ingress / Traefik
            +--> HPA
            |
            +--> Prometheus
                    |
                    +--> Grafana

## Estructura del proyecto

devops-task-api/
 .github/workflows/ci.yml
 docker/Dockerfile
 k8s/
    deployment.yaml
    hpa.yaml
    ingress.yaml
    namespace.yaml
    service.yaml
 security/dast/zap-report.md
 src/
    app.js
    server.js
 tests/app.test.js
 terraform/
    main.tf
    outputs.tf
    variables.tf
    versions.tf
 package.json
 package-lock.json
 README.md

## API

La aplicación está desarrollada con Node.js y Express.

Endpoints principales:

- GET /health
- GET /metrics

### Health Check

El endpoint /health permite comprobar que la aplicación funciona correctamente.

Resultado esperado:

HTTP 200 OK

### Métricas

El endpoint /metrics expone métricas compatibles con Prometheus mediante prom-client.

Métricas principales:

- http_requests_total
- http_request_duration_seconds

