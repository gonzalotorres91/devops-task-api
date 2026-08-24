variable "namespace" {
  description = "Kubernetes namespace for the application"
  type        = string
  default     = "devops-task-api"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "devops-task-api"
}

variable "image" {
  description = "Docker image for the application"
  type        = string
  default     = "ghcr.io/gonzalotorres91/devops-task-api:latest"
}

variable "replicas" {
  description = "Initial number of application replicas"
  type        = number
  default     = 2
}

variable "min_replicas" {
  description = "Minimum HPA replicas"
  type        = number
  default     = 2
}

variable "max_replicas" {
  description = "Maximum HPA replicas"
  type        = number
  default     = 4
}

variable "cpu_target_utilization" {
  description = "Target average CPU utilization for HPA"
  type        = number
  default     = 70
}
