# DevOps Task API

Proyecto DevOps completo que integra una API REST desarrollada con Node.js y Express, containerización con Docker, infraestructura con Terraform, despliegue en Kubernetes/K3s, CI/CD, seguridad y observabilidad.

## 1. Objetivo

El proyecto implementa un flujo DevOps completo desde el código fuente hasta el despliegue y monitoreo de la aplicación.

Incluye:

- API REST con Node.js y Express.
- Tests automatizados con Jest y Supertest.
- Containerización mediante Docker.
- Publicación de imágenes en GitHub Container Registry (GHCR).
- Infraestructura gestionada mediante Terraform.
- Despliegue sobre Kubernetes/K3s.
- Ingress mediante Traefik.
- Escalado automático mediante Horizontal Pod Autoscaler (HPA).
- Pipeline CI/CD mediante GitHub Actions.
- Análisis SAST mediante GitHub CodeQL.
- Análisis DAST mediante OWASP ZAP.
- Smoke tests posteriores al despliegue.
- Métricas Prometheus.
- Visualización mediante Grafana.

## 2. Arquitectura

```text
                         GitHub
                            |
                            v
                    GitHub Actions
                            |
          +-----------------+-----------------+
          |                 |                 |
        Tests             CodeQL          Terraform
          |                 |            Validate/Plan
          +-----------------+-----------------+
                            |
                            v
                    Docker Build / Push
                            |
                            v
                          GHCR
                            |
                            v
                    Kubernetes / K3s
                            |
                 +----------+----------+
                 |                     |
             Deployment             Ingress
             2 replicas             Traefik
                 |                     |
                 +----------+----------+
                            |
                         Service
                            |
                 +----------+----------+
                 |                     |
               Pod 1                 Pod 2
                 |                     |
                 +----------+----------+
                            |
                         HPA 2-4
                            |
                            v
                       Prometheus
                            |
                            v
                         Grafana

Post-deploy:

       /health
          |
       /metrics
          |
          v
     Smoke Tests
          |
          v
   OWASP ZAP DAST



3. Tecnologías

Node.js 22
Express 5
Jest
Supertest
Helmet
prom-client
Docker
GitHub Actions
GitHub Container Registry (GHCR)
Terraform
Kubernetes / K3s
Traefik
Prometheus
Grafana
GitHub CodeQL
OWASP ZAPk

4. Estructura del proyecto

devops-task-api/
 .github/
    workflows/
        ci.yml
 docker/
    Dockerfile
 k8s/
    deployment.yaml
    hpa.yaml
    ingress.yaml
    namespace.yaml
    service.yaml
 security/
    dast/
        zap-report.md
 src/
    app.js
    server.js
 tests/
    app.test.js
 terraform/
    main.tf
    outputs.tf
    variables.tf
    versions.tf
 package.json
 package-lock.json
 README.md

5. Aplicación

La aplicación está desarrollada con Node.js y Express.

Endpoints
Método	Endpoint	Descripción
GET	/health	Health check de la aplicación
GET	/tasks	Obtiene la lista de tareas
POST	/tasks	Crea una nueva tarea
GET	/metrics	Expone métricas para Prometheus
Health Check

El endpoint /health permite verificar que la aplicación está funcionando correctamente.

Respuesta esperada:

HTTP 200 OK

{"status":"ok"}

Tasks

La API proporciona endpoints para consultar y crear tareas.

Metrics

El endpoint /metrics expone métricas compatibles con Prometheus mediante prom-client.

Métricas personalizadas:

http_requests_total
http_request_duration_seconds

También se habilitan métricas por defecto de Node.js mediante collectDefaultMetrics.

6. Tests

Los tests utilizan Jest y Supertest.

Para instalar dependencias:

npm ci

Para ejecutar los tests:

npm test

Los tests forman parte de la primera etapa del pipeline CI/CD.

7. Docker

La aplicación se containeriza utilizando Node.js 22 Alpine.

El Dockerfile utiliza un enfoque multi-stage y genera una imagen de producción optimizada.

La imagen final:

utiliza Node.js 22 Alpine;
instala únicamente dependencias de producción;
limpia el cache de npm;
ejecuta la aplicación como usuario no root;
expone el puerto 3000.

La aplicación se inicia mediante:

npm start
GitHub Container Registry

La pipeline publica la imagen en GHCR:

ghcr.io/gonzalotorres91/devops-task-api:latest

También se genera un tag asociado al commit:

ghcr.io/gonzalotorres91/devops-task-api:sha-<commit>

Esto permite conservar una referencia inmutable de la imagen utilizada por cada ejecución.


8. Terraform

Terraform se utiliza para declarar y gestionar la infraestructura relacionada con Kubernetes.

La configuración se encuentra en:

terraform/
 main.tf
 outputs.tf
 variables.tf
 versions.tf

La pipeline ejecuta las siguientes validaciones:

terraform fmt -check
terraform init
terraform validate
terraform plan

El objetivo es validar la configuración y generar el plan antes de continuar con las etapas posteriores del pipeline.



9. Kubernetes

La aplicación se despliega sobre Kubernetes/K3s.

Namespace:

devops-task-api

Recursos principales:

Namespace.
Deployment.
Service.
Ingress.
Horizontal Pod Autoscaler.



Deployment

El Deployment mantiene:

2 réplicas

Esto proporciona redundancia básica de la aplicación dentro del cluster.

Service

La aplicación se expone internamente mediante un Service de tipo:

ClusterIP
Ingress

El acceso HTTP se gestiona mediante Traefik.

El Ingress dirige las solicitudes hacia el Service de la aplicación.

HPA

El Horizontal Pod Autoscaler está configurado para:

Mínimo: 2 pods
Máximo: 4 pods
CPU objetivo: 70%

Esto permite aumentar o reducir automáticamente la cantidad de réplicas según el consumo de CPU.




10. CI/CD

El pipeline se encuentra en:

.github/workflows/ci.yml

El flujo implementado es:

Tests
  |
  v
SAST - CodeQL
  |
  v
Terraform Validate / Plan
  |
  v
Docker Build / Push
  |
  v
Kubernetes Deploy
  |
  v
Smoke Tests
  |
  v
DAST - OWASP ZAP





Tests

Instala las dependencias y ejecuta:

npm ci
npm test
SAST

GitHub CodeQL analiza el código JavaScript para detectar posibles vulnerabilidades.

Terraform

La pipeline ejecuta:

terraform fmt -check
terraform init
terraform validate
terraform plan




Docker

La pipeline:

inicia sesión en GHCR;
construye la imagen;
publica la imagen latest;
publica una imagen identificada por SHA del commit.
Kubernetes Deploy

La pipeline aplica los manifests:

kubectl apply -f k8s/

Después reinicia el Deployment y espera a que finalice correctamente el rollout.

También verifica:

Deployment.
Pods.
Service.
Ingress.
HPA.



11. Smoke Tests

Después del despliegue se ejecutan pruebas automáticas para verificar que la aplicación realmente responde.

Se verifica:

GET /health

Debe devolver:

HTTP 200
{"status":"ok"}

También se verifica:

GET /metrics

Y se comprueba la presencia de:

http_requests_total
http_request_duration_seconds

Esto permite detectar rápidamente un despliegue que técnicamente terminó pero dejó la aplicación sin funcionar correctamente.



12. Seguridad

La aplicación utiliza Helmet para agregar HTTP security headers.

También se deshabilita:

X-Powered-By

El proyecto incorpora controles de seguridad en diferentes etapas:

CodeQL
  |
  v
SAST
  |
  v
Docker
  |
  v
Kubernetes
  |
  v
Smoke Tests
  |
  v
OWASP ZAP
  |
  v
DAST


SAST

Se utiliza GitHub CodeQL para análisis estático del código.

DAST

Se utiliza OWASP ZAP para realizar un baseline scan contra la aplicación desplegada.

Los reportes generados incluyen:

HTML.
Markdown.
JSON.

Los reportes del pipeline se almacenan como artifact de GitHub Actions.

13. DAST - Resultado documentado

El proyecto contiene un reporte DAST previamente generado:

security/dast/zap-report.md

Resultado documentado:

61 PASS
6 WARN
0 FAIL

Además, la pipeline actual ejecuta nuevamente OWASP ZAP después del despliegue para realizar una validación dinámica.

14. Observabilidad

La aplicación implementa instrumentación mediante prom-client.

Flujo de observabilidad:

API
 |
 | /metrics
 v
Prometheus
 |
 v
Grafana



Métricas personalizadas
http_requests_total

Contador del total de solicitudes HTTP.

Labels:

method
route
status_code
Duración de solicitudes
http_request_duration_seconds

Histograma de duración de las solicitudes HTTP.

También se habilitan métricas por defecto del runtime de Node.js.



15. Estado de Kubernetes

El despliegue validado incluye:

Deployment: 2/2 Ready
Pods: 2 Running
Service: ClusterIP
Ingress: Traefik
HPA: 2-4 replicas
CPU target: 70%

La aplicación fue validada mediante el endpoint:

http://10.0.2.15/health

con respuesta:

HTTP 200 OK

{"status":"ok"}



16. Evidencias del proyecto

Las principales evidencias se encuentran en:

.github/workflows/ci.yml
docker/Dockerfile
k8s/
terraform/
security/dast/zap-report.md
tests/
src/

La pipeline de GitHub Actions constituye la evidencia del flujo CI/CD.

Los manifests de Kubernetes constituyen la evidencia del despliegue.

Terraform constituye la evidencia de infraestructura declarativa.

El reporte ZAP constituye la evidencia del análisis DAST.

La instrumentación de /metrics constituye la evidencia de observabilidad.


17. Repositorio

Repositorio:

github.com/gonzalotorres91/devops-task-api

Rama principal:

main

Último commit del proyecto:

bf073fa
ci: add smoke tests and dast security scan


Developer
    |
    v
GitHub
    |
    v
GitHub Actions
    |
    +--> Tests
    |
    +--> CodeQL
    |
    +--> Terraform
    |
    +--> Docker
    |
    +--> GHCR
    |
    +--> Kubernetes
             |
             +--> Traefik
             |
             +--> Service
             |
             +--> Deployment
             |       |
             |       +--> Pod
             |       +--> Pod
             |
             +--> HPA
             |
             +--> Prometheus
                     |
                     v
                   Grafana
             |
             v
        Smoke Tests
             |
             v
          OWASP ZAP



18. Flujo completo

El flujo final del proyecto es:Developer
    |
    v
GitHub
    |
    v
GitHub Actions
    |
    +--> Tests
    |
    +--> CodeQL
    |
    +--> Terraform
    |
    +--> Docker
    |
    +--> GHCR
    |
    +--> Kubernetes
             |
             +--> Traefik
             |
             +--> Service
             |
             +--> Deployment
             |       |
             |       +--> Pod
             |       +--> Pod
             |
             +--> HPA
             |
             +--> Prometheus
                     |
                     v
                   Grafana
             |
             v
        Smoke Tests
             |
             v
          OWASP ZAP


19. Conclusión

El proyecto implementa un pipeline DevOps completo que integra desarrollo, testing, seguridad, infraestructura como código, containerización, despliegue automatizado, escalado, smoke testing y observabilidad.

El resultado es una API REST desplegada en Kubernetes con controles automatizados de calidad y seguridad y con monitoreo mediante Prometheus y Grafana.
