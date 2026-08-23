module "infrastructure" {
  source               = "../../"
  project_name         = var.project_name
  environment          = "prod"
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24"]
  private_subnet_cidrs = ["10.2.10.0/24", "10.2.20.0/24"]
  availability_zones   = var.availability_zones
  instance_type        = "t3.medium"
  instance_count       = 4
}
