output "resource_group" {
  description = "Azure resource group name"
  value       = azurerm_resource_group.rg.name
}

output "cluster_name" {
  description = "AKS cluster name"
  value       = azurerm_kubernetes_cluster.aks.name
}

output "kubeconfig_command" {
  description = "Command to configure kubectl for this cluster"
  value       = "az aks get-credentials --resource-group ${azurerm_resource_group.rg.name} --name ${azurerm_kubernetes_cluster.aks.name}"
}

output "bookinfo_url_command" {
  description = "Command to get the Bookinfo ingress IP after deploy"
  value       = "kubectl get svc -n istio-system istio-ingress -o jsonpath='{.status.loadBalancer.ingress[0].ip}'"
}

output "dynatrace_endpoint" {
  description = "Dynatrace OTLP endpoint in use"
  value       = var.dynatrace_endpoint
}
