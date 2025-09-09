module "ecr" {
  source       = "./modules/ecr"
  name         = "ak12_dev_repo"
  max_images   = 10
  scan_on_push = false
  cost_center  = "infra"
  team         = "devops"
  region       = "us-east-1"
  environment  = "dev"
}
