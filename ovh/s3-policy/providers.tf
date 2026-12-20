# NOTE: you might want to override this files with your own if you are using terragrunt
#       and are using more module to compose your stack

terraform {
  required_version = "~> 1.3"
  # Each standalone module must declare its provider requirements.
  # jscpd:ignore-start
  required_providers {
    time = {
      source  = "hashicorp/time"
      version = "~> 0.14.2"
    }
    ovh = {
      source  = "ovh/ovh"
      version = "~> 0.24.0"
    }
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.49.0"
    }
  }
  # jscpd:ignore-end
}
