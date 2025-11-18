variable "project_name" {
  type = string
}

# Fake network ID
resource "local_file" "network_config" {
  filename = "${path.module}/network.conf"
  content  = "network for project: ${var.project_name}"
}

module "subnet" {
  source = "./submodule"
  parent_network_id = local_file.network_config.id
}

output "network_id" {
  value = local_file.network_config.id
}

output "subnet_id" {
  value = module.subnet.subnet_id
}