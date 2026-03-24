output "registry_name" {
  value = scaleway_registry_namespace.registry.name
}

output "k8s_cluster_name" {
  value = scaleway_k8s_cluster.cluster.name
}

output "database_name" {
  value = scaleway_rdb_instance.database.name
}

output "database_replica_id" {
  value = scaleway_rdb_read_replica.replica.id
}

output "bucket_name" {
  value = scaleway_object_bucket.bucket.name
}

output "load_balancer_name" {
  value = scaleway_lb.lb.name
}

output "load_balancer_ip" {
  value = scaleway_lb.lb.ip_address
}

output "dns_record" {
  value = "validation.${var.dns_zone}"
}