# Tofu/provider

terraform {
  required_version = ">=1.6"
  required_providers {
    openstack = {
      source = "terraform-provider-openstack/openstack"
      version = "~> 2.1"
    }
  }
}

provider "openstack" {
  cloud = "openstack"
}

# Security groups

data "openstack_networking_secgroup_v2" "http" {
  name = "HTTP"
}

data "openstack_networking_secgroup_v2" "https" {
  name = "HTTPS"
}

data "openstack_networking_secgroup_v2" "ssh" {
  name = "SSH"
}

# Models volume

resource "openstack_blockstorage_volume_v3" "models" {
  name = "${var.vm_name}-models"
  size = var.model_volume_size
}