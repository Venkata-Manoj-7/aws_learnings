variable "filename" {
  type    = string
  default = "terraform_file.txt"
}
variable "file_content" {
  type    = string
  default = "This file is created using Terraform local provider, we can automate file creation using Terraform instead of creating files manually every time."
}