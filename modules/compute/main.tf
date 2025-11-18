variable "project_name" {
  type = string
}

variable "network_id" {
  type = string
}

resource "local_file" "compute_instance" {
  filename = "${path.module}/compute_instance.txt"
  content  = <<EOF
Compute instance for project: ${var.project_name}
Attached to network: ${var.network_id}
EOF
}

output "instance_id" {
  value = local_file.compute_instance.id
}
