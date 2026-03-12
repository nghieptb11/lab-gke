regional     = false
deletion_protection = false

node_pools = [
  {
    name               = "default-node-pool"
    machine_type       = "e2-medium"
    min_count          = 0
    max_count          = 0
    disk_size_gb       = 20
    disk_type          = "pd-standard"
    image_type         = "COS_CONTAINERD"
    auto_repair        = true
    auto_upgrade       = true
    initial_node_count = 1
  }
]
