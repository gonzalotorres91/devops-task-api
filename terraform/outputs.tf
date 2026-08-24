output "namespace" {
  description = "Kubernetes namespace"
  value       = kubernetes_namespace.app.metadata[0].name
}

output "service_name" {
  description = "Kubernetes service name"
  value       = kubernetes_service.app.metadata[0].name
}

output "ingress_name" {
  description = "Kubernetes ingress name"
  value       = kubernetes_ingress_v1.app.metadata[0].name
}

output "deployment_name" {
  description = "Kubernetes deployment name"
  value       = kubernetes_deployment.app.metadata[0].name
}

output "hpa_name" {
  description = "Kubernetes HPA name"
  value       = kubernetes_horizontal_pod_autoscaler_v2.app.metadata[0].name
}

output "container_image" {
  description = "Container image deployed"
  value       = var.image
}
