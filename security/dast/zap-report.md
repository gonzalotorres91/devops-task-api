# DAST - OWASP ZAP

## Objetivo

Analisis dinamico de seguridad de la API devops-task-api desplegada en Kubernetes.

## Herramienta

- OWASP ZAP
- Imagen: ghcr.io/zaproxy/zaproxy:stable
- Tipo: ZAP Baseline Scan

## Target

http://10.0.2.15/health

## Resultado

- PASS: 61
- WARN: 6
- FAIL: 0

Resultado: FAIL-NEW: 0 / WARN-NEW: 6 / PASS: 61

## Hallazgos principales

- X-Content-Type-Options Header Missing
- Server Leaks Information via X-Powered-By HTTP Response Header Field(s)
- Storable and Cacheable Content
- CSP: Failure to Define Directive with No Fallback
- Permissions Policy Header Not Set
- Cross-Origin-Resource-Policy Header Missing or Invalid

## Remediacion

Se incorporo Helmet a Express y se deshabilito el header X-Powered-By.

## Validacion posterior

- npm test: 3 tests passed.
- Imagen Docker reconstruida correctamente.
- Imagen publicada en GitHub Container Registry.
- Kubernetes realizo correctamente el rollout.
- Los 2 pods quedaron en estado Running.
- Endpoint /health respondio HTTP 200 OK.
- La respuesta mostro headers de seguridad.
- X-Powered-By dejo de aparecer.

## Limitacion del entorno

Se intento ejecutar nuevamente ZAP mediante el Automation Framework, pero ZAP quedo bloqueado durante su inicializacion en la VM local.

La ejecucion inicial del ZAP Baseline Scan fue completada correctamente y produjo 0 FAIL, 6 WARN y 61 PASS.

## Conclusion

El DAST inicial no encontro vulnerabilidades clasificadas como FAIL. Los warnings detectados fueron utilizados para realizar hardening adicional de la API mediante Helmet y la desactivacion de X-Powered-By.
