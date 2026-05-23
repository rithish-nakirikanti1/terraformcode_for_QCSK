module "vpc" {
  source = "./modules/vpc"
}

module "security_group" {
  source = "./modules/security-group"

  vpc_id = module.vpc.vpc_id
}

# ---------------------------------
# API VM (PUBLIC SUBNET)
# ---------------------------------

module "api_vm" {
  source = "./modules/ec2"

  instance_name = "api-vm"

  subnet_id      = module.vpc.public_subnet_id
  security_group = module.security_group.sg_id
  key_name       = var.key_name
}

# ---------------------------------
# MATH WORKER VM (PRIVATE SUBNET 1)
# ---------------------------------

module "math_worker_vm" {
  source = "./modules/ec2"

  instance_name = "math-worker-vm"

  subnet_id      = module.vpc.private_subnet_1_id
  security_group = module.security_group.sg_id
  key_name       = var.key_name
}

# ---------------------------------
# STATE WORKER VM (PRIVATE SUBNET 2)
# ---------------------------------

module "state_worker_vm" {
  source = "./modules/ec2"

  instance_name = "state-worker-vm"

  subnet_id      = module.vpc.private_subnet_2_id
  security_group = module.security_group.sg_id
  key_name       = var.key_name
}