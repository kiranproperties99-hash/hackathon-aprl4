output "gke_cluster_name" {
  value = module.gke.cluster_name
}

output "gke_cluster_endpoint" {
  value     = module.gke.cluster_endpoint
  sensitive = true
}

output "artifact_registry_url" {
  value = module.artifact_registry.registry_url
}

output "vpc_name" {
  value = module.vpc.network_name
}
