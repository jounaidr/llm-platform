# Tofu/provider

terraform {
  required_version = ">=1.6"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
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

# VM provision

resource "openstack_compute_instance_v2" "llm_server" {
  name        = var.vm_name
  flavor_name = var.flavor
  image_name  = var.image
  key_pair    = var.keypair
  security_groups = [
    data.openstack_networking_secgroup_v2.http.name,
    data.openstack_networking_secgroup_v2.https.name,
    data.openstack_networking_secgroup_v2.ssh.name,
  ]

  network {
    name = var.network
  }
}

resource "openstack_compute_volume_attach_v3" "models" {
  instance_id = openstack_compute_instance_v2.llm_server.id
  volume_id   = openstack_blockstorage_volume_v3.models.id
}