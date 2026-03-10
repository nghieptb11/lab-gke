
cluster_name = "dev-gke-cluster"
regional     = false
deletion_protection = false

node_pools = [
  {
    name               = "default-node-pool"
    machine_type       = "e2-medium"
    min_count          = 1
    max_count          = 2
    disk_size_gb       = 20
    disk_type          = "pd-standard"
    image_type         = "COS_CONTAINERD"
    auto_repair        = true
    auto_upgrade       = true
    initial_node_count = 1
  }
]
