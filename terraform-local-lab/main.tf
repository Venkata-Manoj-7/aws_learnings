resource "local_file" "terraform_local" {
  filename = "${path.module}/${var.filename}"
  content  = var.file_content
}

