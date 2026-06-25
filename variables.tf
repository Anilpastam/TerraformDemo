# ── Azure ────────────────────────────────────────────────────────────────────

variable "location" {
  description = "Azure region to deploy into"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "rg-terraform-demo"
}

variable "cluster_name" {
  description = "AKS cluster name"
  type        = string
  default     = "aks-terraform-demo"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the AKS cluster"
  type        = string
  default     = "1.30"
}

variable "node_count" {
  description = "Initial number of nodes in the default node pool"
  type        = number
  default     = 2
}

variable "node_vm_size" {
  description = "Azure VM SKU for the AKS node pool"
  type        = string
  default     = "Standard_D4s_v3"
}

# ── Dynatrace ────────────────────────────────────────────────────────────────

variable "dynatrace_endpoint" {
  description = "Dynatrace OTLP ingest endpoint, e.g. https://<env>.live.dynatrace.com/api/v2/otlp"
  type        = string
}

variable "dynatrace_api_token" {
  description = "Dynatrace API token with openTelemetryTrace.ingest, metrics.ingest, and logs.ingest scopes"
  type        = string
  sensitive   = true
}
