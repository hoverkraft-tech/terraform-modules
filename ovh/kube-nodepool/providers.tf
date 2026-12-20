terraform {
  required_version = "~> 1.3"
  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = "~> 0.24.0"
    }
    time = {
      source  = "hashicorp/time",
      version = "~> 0.14.2"
    }
  }
}
