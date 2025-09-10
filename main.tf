module "vpc" {
  source       = "./modules/vpc"
  project_name = var.project_name
}

module "ec2" {
  source            = "./modules/ec2"
  project_name      = var.project_name
  key_name          = var.key_name
  public_subnet_ids = module.vpc.public_subnet_ids
  ec2_sg_id         = module.vpc.ec2_sg_id
  db_secret_name    = module.rds.db_secret_name
}

module "rds" {
  source            = "./modules/rds"
  project_name      = var.project_name
  db_username       = var.db_username
  private_subnet_ids = module.vpc.private_subnet_ids
  rds_sg_id         = module.vpc.rds_sg_id
}
