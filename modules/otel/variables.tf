variable "dynatrace_endpoint" {
  description = "Dynatrace OTLP ingest endpoint"
  type        = string
}

variable "dynatrace_api_token" {
  description = "Dynatrace API token"
  type        = string
  sensitive   = true
}

variable "otel_collector_version" {
  description = "OpenTelemetry Collector Helm chart version"
  type        = string
  default     = "0.95.0"
}
