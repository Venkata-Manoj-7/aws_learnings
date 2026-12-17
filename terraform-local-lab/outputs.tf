output "created_file_path" {
  description = "Path of the generated local file"
  value       = local_file.terraform_local.filename
}

output "created_file_id" {
  description = "Terraform Created File id "
  value       = local_file.terraform_local.id
}