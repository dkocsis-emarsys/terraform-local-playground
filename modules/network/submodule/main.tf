variable "parent_network_id" {
  type = string
}

resource "null_resource" "subnet" {
  triggers = {
    parent = var.parent_network_id
  }
}

output "subnet_id" {
  value = null_resource.subnet.id
}