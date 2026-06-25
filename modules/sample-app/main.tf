resource "kubernetes_namespace" "bookinfo" {
  metadata {
    name = "bookinfo"
    labels = {
      # Enables automatic Istio sidecar injection in this namespace
      "istio-injection" = "enabled"
    }
  }
}

# Istio Bookinfo sample application
resource "kubernetes_manifest" "bookinfo_app" {
  for_each = toset([
    "productpage",
    "details",
    "ratings",
    "reviews-v1",
    "reviews-v2",
    "reviews-v3",
  ])

  manifest = {
    apiVersion = "v1"
    kind       = "ConfigMap"
    metadata = {
      name      = "bookinfo-placeholder-${each.key}"
      namespace = kubernetes_namespace.bookinfo.metadata[0].name
    }
    data = {
      component = each.key
    }
  }
}

# Deploy the Bookinfo app via kubectl apply using a null_resource
resource "null_resource" "bookinfo_deploy" {
  triggers = {
    namespace = kubernetes_namespace.bookinfo.metadata[0].name
  }

  provisioner "local-exec" {
    command = "kubectl apply -n bookinfo -f https://raw.githubusercontent.com/istio/istio/release-1.21/samples/bookinfo/platform/kube/bookinfo.yaml"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "kubectl delete -n bookinfo -f https://raw.githubusercontent.com/istio/istio/release-1.21/samples/bookinfo/platform/kube/bookinfo.yaml --ignore-not-found=true"
  }

  depends_on = [kubernetes_namespace.bookinfo]
}

# Istio VirtualService to expose the productpage
resource "kubernetes_manifest" "bookinfo_gateway" {
  manifest = {
    apiVersion = "networking.istio.io/v1alpha3"
    kind       = "Gateway"
    metadata = {
      name      = "bookinfo-gateway"
      namespace = kubernetes_namespace.bookinfo.metadata[0].name
    }
    spec = {
      selector = {
        istio = "ingress"
      }
      servers = [{
        port = {
          number   = 80
          name     = "http"
          protocol = "HTTP"
        }
        hosts = ["*"]
      }]
    }
  }

  depends_on = [null_resource.bookinfo_deploy]
}

resource "kubernetes_manifest" "bookinfo_virtualservice" {
  manifest = {
    apiVersion = "networking.istio.io/v1alpha3"
    kind       = "VirtualService"
    metadata = {
      name      = "bookinfo"
      namespace = kubernetes_namespace.bookinfo.metadata[0].name
    }
    spec = {
      hosts    = ["*"]
      gateways = ["bookinfo-gateway"]
      http = [{
        match = [{
          uri = { exact = "/productpage" }
        }]
        route = [{
          destination = {
            host = "productpage"
            port = { number = 9080 }
          }
        }]
      }]
    }
  }

  depends_on = [kubernetes_manifest.bookinfo_gateway]
}
