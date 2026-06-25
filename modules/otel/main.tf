resource "kubernetes_namespace" "otel_system" {
  metadata {
    name = "otel-system"
    labels = {
      "istio-injection" = "enabled"
    }
  }
}

# Store the Dynatrace API token as a Kubernetes secret
resource "kubernetes_secret" "dynatrace_token" {
  metadata {
    name      = "dynatrace-otel-token"
    namespace = kubernetes_namespace.otel_system.metadata[0].name
  }

  data = {
    api_token = var.dynatrace_api_token
  }

  type = "Opaque"
}

resource "helm_release" "otel_collector" {
  name       = "otel-collector"
  repository = "https://open-telemetry.github.io/opentelemetry-helm-charts"
  chart      = "opentelemetry-collector"
  version    = var.otel_collector_version
  namespace  = kubernetes_namespace.otel_system.metadata[0].name

  values = [
    templatefile("${path.module}/otel-collector-values.yaml.tpl", {
      dynatrace_endpoint  = var.dynatrace_endpoint
      dynatrace_token_ref = kubernetes_secret.dynatrace_token.metadata[0].name
    })
  ]

  depends_on = [kubernetes_secret.dynatrace_token]
}
