output "cluster_name" {
  description = "Minikube cluster name"
  value       = minikube_cluster.demo.cluster_name
}

output "kubeconfig_path" {
  description = "Path to the generated kubeconfig"
  value       = "~/.kube/config (context: ${var.cluster_name})"
}

output "sample_app_url" {
  description = "Run: minikube service frontend -n bookinfo --url"
  value       = "Run: minikube service frontend -n bookinfo --url"
}

output "dynatrace_endpoint" {
  description = "Dynatrace OTLP endpoint in use"
  value       = var.dynatrace_endpoint
}
