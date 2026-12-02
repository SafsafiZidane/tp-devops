terraform {
  # The backend decides WHERE the state file is stored
  backend "local" {
    path = "../shared-state/terraform.tfstate"   # relative to this folder
  }
}

provider "random" {}

# A "pet" = random name like "valid-puma"
resource "random_pet" "demo" {
  length    = 2     # 2 English words
  separator = "-"   # valid-puma
}                                                                                                                                                                                                                                                                                                                                                                                                       