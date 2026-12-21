terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.25"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}

variable "shehreyarkhansrk" {
  description = "Your Docker Hub username"
  type        = string
}

resource "kubernetes_namespace" "prod" {
  metadata {
    name = "terraform-prod"
  }
}

resource "kubernetes_deployment" "web_app" {
  metadata {
    name      = "tf-devops-app"
    namespace = kubernetes_namespace.prod.metadata[0].name
  }
  spec {
    replicas = 2
    selector {
      match_labels = {
        app = "tf-devops"
      }
    }
    template {
      metadata {
        labels = {
          app = "tf-devops"
        }
      }
      spec {
        container {
          image = "${var.docker_username}/junior-devops-app:latest"
          name  = "web-app"
          port {
            container_port = 3000
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "web_service" {
  metadata {
    name      = "tf-devops-service"
    namespace = kubernetes_namespace.prod.metadata[0].name
  }
  spec {
    selector = {
      app = "tf-devops"
    }
    port {
      port        = 80
      target_port = 3000
    }
    type = "NodePort"
  }
}

output "deployed_namespace" {
  value = kubernetes_namespace.prod.metadata[0].name
}
