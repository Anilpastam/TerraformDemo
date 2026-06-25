resource "minikube_cluster" "demo" {
  cluster_name = var.cluster_name
  cpus         = var.cluster_cpus
  memory       = var.cluster_memory

  addons = [
    "default-storageclass",
    "storage-provisioner",
    "metrics-server",
  ]
}

module "istio" {
  source = "./modules/istio"

  depends_on = [minikube_cluster.demo]
}

module "otel" {
  source = "./modules/otel"

  dynatrace_endpoint  = var.dynatrace_endpoint
  dynatrace_api_token = var.dynatrace_api_token

  depends_on = [module.istio]
}

module "sample_app" {
  source = "./modules/sample-app"

  depends_on = [module.otel]
}
