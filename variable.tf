variable "aws_region" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

# Source DB (RDS Postgres)
variable "source_db_host" {
  type = string
}
variable "source_db_port" {
  type = number
}
variable "source_db_name" {
  type = string
}
variable "source_db_user" {
  type = string
}
variable "source_db_password" {
  type      = string
  sensitive = true
}

# Target DB (Redshift Serverless)
variable "target_db_name" {
  type = string
}
variable "target_db_user" {
  type = string
}
variable "target_db_password" {
  type      = string
  sensitive = true
}

variable "redshift_base_capacity" {
  type    = number
  default = 32
}
