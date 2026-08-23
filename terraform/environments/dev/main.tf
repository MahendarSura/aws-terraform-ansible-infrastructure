module "infrastructure" {
  source               = "../../"
  project_name         = var.project_name
  environment          = "dev"
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
  availability_zones   = var.availability_zones
  instance_type        = "t3.micro"
  instance_count       = 2
}
