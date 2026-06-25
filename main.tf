resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.cluster_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = var.cluster_name
  kubernetes_version  = var.kubernetes_version

  default_node_pool {
    name       = "system"
    node_count = var.node_count
    vm_size    = var.node_vm_size

    upgrade_settings {
      max_surge = "10%"
    }
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin = "azure"
    network_policy = "azure"
  }

  tags = {
    environment = "demo"
    managed_by  = "terraform"
  }
}

module "istio" {
  source = "./modules/istio"

  depends_on = [azurerm_kubernetes_cluster.aks]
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
