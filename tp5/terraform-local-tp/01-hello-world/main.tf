# Block "terraform": project metadata
terraform {
  required_version = ">= 1.5"
  required_providers {
    local = {
      source  = "hashicorp/local"   # where the plugin comes from
      version = "~> 2.5"            # ~> = compatible with 2.x
    }
  }
}

# "resource": an object managed by Terraform
resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"   # path.module = folder of the .tf file
  content  = "Bonjour depuis Terraform !"
}