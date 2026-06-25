resource "kubernetes_namespace" "istio_system" {
  metadata {
    name = "istio-system"
  }
}

# Istio base CRDs
resource "helm_release" "istio_base" {
  name       = "istio-base"
  repository = "https://istio-release.storage.googleapis.com/charts"
  chart      = "base"
  version    = var.istio_version
  namespace  = kubernetes_namespace.istio_system.metadata[0].name

  set {
    name  = "defaultRevision"
    value = "default"
  }
}

# Istiod control plane
resource "helm_release" "istiod" {
  name       = "istiod"
  repository = "https://istio-release.storage.googleapis.com/charts"
  chart      = "istiod"
  version    = var.istio_version
  namespace  = kubernetes_namespace.istio_system.metadata[0].name

  set {
    name  = "meshConfig.enableTracing"
    value = "true"
  }

  # Send traces to the OpenTelemetry Collector in the otel-system namespace
  set {
    name  = "meshConfig.defaultConfig.tracing.zipkin.address"
    value = "otel-collector.otel-system.svc.cluster.local:9411"
  }

  set {
    name  = "meshConfig.defaultConfig.tracing.sampling"
    value = "100"
  }

  depends_on = [helm_release.istio_base]
}

# Ingress gateway
resource "helm_release" "istio_ingress" {
  name       = "istio-ingress"
  repository = "https://istio-release.storage.googleapis.com/charts"
  chart      = "gateway"
  version    = var.istio_version
  namespace  = kubernetes_namespace.istio_system.metadata[0].name

  depends_on = [helm_release.istiod]
}
