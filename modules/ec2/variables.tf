variable "project_name" { type = string }
variable "key_name" { type = string }
variable "public_subnet_ids" { type = list(string) }
variable "ec2_sg_id" { type = string }
variable "db_secret_name" {
  type = string
}

