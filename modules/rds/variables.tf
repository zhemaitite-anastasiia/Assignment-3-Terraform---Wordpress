variable "project_name" {
  type = string
}

variable "db_subnet_ids" {
  description = "Private subnet IDs for RDS"
  type        = list(string)
}

variable "rds_sg_id" {
  description = "Security group for RDS"
  type        = string
}
