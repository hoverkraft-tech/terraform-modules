terraform {
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.49.0"
    }
    time = {
      source  = "hashicorp/time",
      version = "~> 0.14.2"
    }
  }
  required_version = "~> 1.3"
}
