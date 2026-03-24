variable "prenom" {
  description = "Prenom used in resource names"
  type        = string
  default     = "ahmed"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "validation"
}

variable "scw_region" {
  description = "Scaleway region"
  type        = string
  default     = "fr-par"
}

variable "scw_zone" {
  description = "Scaleway zone"
  type        = string
  default     = "fr-par-1"
}

variable "k8s_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.31.2"
}

variable "k8s_node_type" {
  description = "Kubernetes node type"
  type        = string
  default     = "DEV1-M"
}

variable "db_engine" {
  description = "Database engine"
  type        = string
  default     = "PostgreSQL-15"
}

variable "db_node_type" {
  description = "Database node type"
  type        = string
  default     = "DB-DEV-S"
}

variable "db_user_name" {
  description = "Database username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "lb_type" {
  description = "Load balancer type"
  type        = string
  default     = "LB-S"
}

variable "dns_zone" {
  description = "DNS zone"
  type        = string
  default     = "kiowy.net"
}