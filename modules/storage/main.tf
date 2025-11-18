variable "project_name" {
  type = string
}

resource "local_file" "bucket" {
  filename = "${path.module}/bucket.txt"
  content  = "Local bucket for project: ${var.project_name}"
}

output "bucket_id" {
  value = local_file.bucket.id
}