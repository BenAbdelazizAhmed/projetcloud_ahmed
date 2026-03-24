terraform {
  required_version = ">= 0.13"

  required_providers {
    scaleway = {
      source = "scaleway/scaleway"
    }
  }
}

provider "scaleway" {
  region = var.scw_region
  zone   = var.scw_zone
}

resource "scaleway_registry_namespace" "registry" {
  name        = "${var.prenom}-${var.environment}-registry"
  description = "Container registry for validation project"
  is_public   = false
}

resource "scaleway_k8s_cluster" "cluster" {
  name                        = "${var.prenom}-${var.environment}-k8s"
  version                     = var.k8s_version
  cni                         = "cilium"
  delete_additional_resources = false
}

resource "scaleway_k8s_pool" "pool" {
  cluster_id = scaleway_k8s_cluster.cluster.id
  name       = "${var.prenom}-${var.environment}-pool"
  node_type  = var.k8s_node_type
  size       = 3
}

resource "scaleway_rdb_instance" "database" {
  name              = "${var.prenom}-${var.environment}-db"
  engine            = var.db_engine
  node_type         = var.db_node_type
  is_ha_cluster     = false
  disable_backup    = true
  user_name         = var.db_user_name
  password          = var.db_password
  volume_type       = "sbs_5k"
  volume_size_in_gb = 10
}

resource "scaleway_rdb_read_replica" "replica" {
  instance_id = scaleway_rdb_instance.database.id
  region      = var.scw_region
}

resource "scaleway_object_bucket" "bucket" {
  name = "${var.prenom}-${var.environment}-bucket"
}

resource "scaleway_lb" "lb" {
  name = "${var.prenom}-${var.environment}-lb"
  type = var.lb_type
}

resource "scaleway_domain_record" "validation_dns" {
  dns_zone = var.dns_zone
  name     = "validation"
  type     = "A"
  data     = scaleway_lb.lb.ip_address
  ttl      = 300
}