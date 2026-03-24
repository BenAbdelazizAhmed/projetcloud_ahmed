C:\Users\LENOVO\projetcloud_ahmed\foundation>terraform plan

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the
following symbols:
  + create

Terraform will perform the following actions:

  # scaleway_domain_record.validation_dns will be created
  + resource "scaleway_domain_record" "validation_dns" {
      + data       = (known after apply)
      + dns_zone   = "kiowy.net"
      + fqdn       = (known after apply)
      + id         = (known after apply)
      + name       = "validation"
      + priority   = (known after apply)
      + project_id = (known after apply)
      + root_zone  = (known after apply)
      + ttl        = 300
      + type       = "A"
    }

  # scaleway_k8s_cluster.cluster will be created
  + resource "scaleway_k8s_cluster" "cluster" {
      + apiserver_url               = (known after apply)
      + cni                         = "cilium"
      + created_at                  = (known after apply)
      + delete_additional_resources = false
      + id                          = (known after apply)
      + kubeconfig                  = (sensitive value)
      + name                        = "ahmed-validation-k8s"
      + organization_id             = (known after apply)
      + pod_cidr                    = (known after apply)
      + project_id                  = (known after apply)
      + service_cidr                = (known after apply)
      + service_dns_ip              = (known after apply)
      + status                      = (known after apply)
      + type                        = (known after apply)
      + updated_at                  = (known after apply)
      + upgrade_available           = (known after apply)
      + version                     = "1.31.2"
      + wildcard_dns                = (known after apply)

      + auto_upgrade (known after apply)

      + autoscaler_config (known after apply)

      + open_id_connect_config (known after apply)
    }

  # scaleway_k8s_pool.pool will be created
  + resource "scaleway_k8s_pool" "pool" {
      + autohealing            = false
      + autoscaling            = false
      + cluster_id             = (known after apply)
      + container_runtime      = "containerd"
      + created_at             = (known after apply)
      + current_size           = (known after apply)
      + id                     = (known after apply)
      + max_size               = (known after apply)
      + min_size               = 1
      + name                   = "ahmed-validation-pool"
      + node_type              = "DEV1-M"
      + nodes                  = (known after apply)
      + public_ip_disabled     = false
      + root_volume_size_in_gb = (known after apply)
      + root_volume_type       = (known after apply)
      + security_group_id      = (known after apply)
      + size                   = 3
      + status                 = (known after apply)
      + updated_at             = (known after apply)
      + version                = (known after apply)
      + wait_for_pool_ready    = true

      + upgrade_policy (known after apply)
    }

  # scaleway_lb.lb will be created
  + resource "scaleway_lb" "lb" {
      + external_private_networks = false
      + id                        = (known after apply)
      + ip_address                = (known after apply)
      + ip_id                     = (known after apply)
      + ip_ids                    = (known after apply)
      + ipv6_address              = (known after apply)
      + name                      = "ahmed-validation-lb"
      + organization_id           = (known after apply)
      + private_ips               = (known after apply)
      + project_id                = (known after apply)
      + region                    = (known after apply)
      + ssl_compatibility_level   = "ssl_compatibility_level_intermediate"
      + type                      = "LB-S"

      + private_network (known after apply)
    }

  # scaleway_object_bucket.bucket will be created
  + resource "scaleway_object_bucket" "bucket" {
      + acl                 = "private"
      + api_endpoint        = (known after apply)
      + endpoint            = (known after apply)
      + force_destroy       = false
      + id                  = (known after apply)
      + name                = "ahmed-validation-bucket"
      + object_lock_enabled = false
      + project_id          = (known after apply)

      + cors_rule (known after apply)

      + versioning (known after apply)
    }

  # scaleway_rdb_instance.database will be created
  + resource "scaleway_rdb_instance" "database" {
      + backup_same_region        = (known after apply)
      + backup_schedule_frequency = (known after apply)
      + backup_schedule_retention = (known after apply)
      + certificate               = (known after apply)
      + disable_backup            = true
      + endpoint_ip               = (known after apply)
      + endpoint_port             = (known after apply)
      + engine                    = "PostgreSQL-15"
      + id                        = (known after apply)
      + is_ha_cluster             = false
      + name                      = "ahmed-validation-db"
      + node_type                 = "DB-DEV-S"
      + organization_id           = (known after apply)
      + password                  = (sensitive value)
      + project_id                = (known after apply)
      + read_replicas             = (known after apply)
      + settings                  = (known after apply)
      + upgradable_versions       = (known after apply)
      + user_name                 = "admin"
      + volume_size_in_gb         = 10
      + volume_type               = "sbs_5k"

      + logs_policy (known after apply)

      + private_ip (known after apply)
    }

  # scaleway_rdb_read_replica.replica will be created
  + resource "scaleway_rdb_read_replica" "replica" {
      + id          = (known after apply)
      + instance_id = (known after apply)
      + same_zone   = true
    }

  # scaleway_registry_namespace.registry will be created
  + resource "scaleway_registry_namespace" "registry" {
      + description     = "Container registry for validation project"
      + endpoint        = (known after apply)
      + id              = (known after apply)
      + is_public       = false
      + name            = "ahmed-validation-registry"
      + organization_id = (known after apply)
      + project_id      = (known after apply)
    }

Plan: 8 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + bucket_name         = "ahmed-validation-bucket"
  + database_name       = "ahmed-validation-db"
  + database_replica_id = (known after apply)
  + dns_record          = "validation.kiowy.net"
  + k8s_cluster_name    = "ahmed-validation-k8s"
  + load_balancer_ip    = (known after apply)
  + load_balancer_name  = "ahmed-validation-lb"
  + registry_name       = "ahmed-validation-registry"

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions if
you run "terraform apply" now.

C:\Users\LENOVO\projetcloud_ahmed\foundation>
C:\Users\LENOVO\projetcloud_ahmed\foundation>