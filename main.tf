terraform {
  required_version = ">= 1.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

# "Cloud-like" project name
variable "project_name" {
  type    = string
  default = "local-playground"
}

module "network" {
  source = "./modules/network"
  project_name = var.project_name
}

module "compute" {
  source = "./modules/compute"
  project_name = var.project_name
  network_id   = module.network.network_id
}

module "storage" {
  source = "./modules/storage"
  project_name = var.project_name
}