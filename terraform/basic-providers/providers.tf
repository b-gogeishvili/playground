terraform {
  required_providers {
    http = {
      source = "hashicorp/http"
    }

    local = {
      source = "hashicorp/local"
    }

    random = {
      source = "hashicorp/random"
    }
  }
}

provider "http" {}
provider "local" {}
provider "random" {}
