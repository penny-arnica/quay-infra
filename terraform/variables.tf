variable "region" {
  type    = string
  default = "us-east-1"
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "vpc_id" {
  type        = string
  description = "VPC that hosts the EKS cluster and the database."
}

variable "database_subnet_ids" {
  type        = list(string)
  description = "Subnets for the RDS subnet group."
}

variable "eks_node_security_group_id" {
  type        = string
  description = "Security group of the EKS worker nodes."
}

variable "eks_oidc_provider_arn" {
  type = string
}

variable "eks_oidc_provider_url" {
  type        = string
  description = "OIDC issuer URL without https://"
}

variable "db_instance_class" {
  type    = string
  default = "db.t4g.medium"
}
