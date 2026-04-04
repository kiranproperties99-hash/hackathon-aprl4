provider "google" {
  project = var.project_id
  region  = var.region
}

module "vpc" {
  source      = "./modules/vpc"
  project_id  = var.project_id
  region      = var.region
  environment = var.environment
  vpc_name    = "${var.project_id}-vpc-${var.environment}"
}

module "gke" {
  source       = "./modules/gke"
  project_id   = var.project_id
  region       = var.region
  environment  = var.environment
  cluster_name = "${var.project_id}-gke-${var.environment}"
  network      = module.vpc.network_name
  subnetwork   = module.vpc.private_subnet_name
}

module "artifact_registry" {
  source      = "./modules/artifact-registry"
  project_id  = var.project_id
  region      = var.region
  environment = var.environment
  repo_name   = "hackathon-repo-${var.environment}"
}
