variable "dynatrace_endpoint" {
  description = "Dynatrace OTLP ingest endpoint, e.g. https://<your-env>.live.dynatrace.com/api/v2/otlp"
  type        = string
}

variable "dynatrace_api_token" {
  description = "Dynatrace API token with 'openTelemetryTrace.ingest', 'metrics.ingest', and 'logs.ingest' scopes"
  type        = string
  sensitive   = true
}

variable "cluster_name" {
  description = "Minikube cluster name"
  type        = string
  default     = "terraform-demo"
}

variable "cluster_cpus" {
  description = "Number of CPUs to allocate to the minikube node"
  type        = number
  default     = 4
}

variable "cluster_memory" {
  description = "Memory in MB to allocate to the minikube node"
  type        = number
  default     = 8192
}
