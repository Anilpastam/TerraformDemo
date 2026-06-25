terraform {
  required_version = ">= 1.6.0"

  required_providers {
    minikube = {
      source  = "scott-the-programmer/minikube"
      version = "~> 0.4"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.27"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.13"
    }
  }
}

provider "minikube" {
  kubernetes_version = "v1.30.0"
}

provider "kubernetes" {
  host                   = minikube_cluster.demo.host
  client_certificate     = minikube_cluster.demo.client_certificate
  client_key             = minikube_cluster.demo.client_key
  cluster_ca_certificate = minikube_cluster.demo.cluster_ca_certificate
}

provider "helm" {
  kubernetes {
    host                   = minikube_cluster.demo.host
    client_certificate     = minikube_cluster.demo.client_certificate
    client_key             = minikube_cluster.demo.client_key
    cluster_ca_certificate = minikube_cluster.demo.cluster_ca_certificate
  }
}
