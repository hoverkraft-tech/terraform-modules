terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws",
      version = ">= 4.67.0, < 6.75.1"
    }
    time = {
      source  = "hashicorp/time",
      version = "~> 0.9.1"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.1.0"
    }
  }
  required_version = "~> 1.3"
}
