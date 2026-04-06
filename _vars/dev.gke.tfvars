regional     = false
deletion_protection = false

node_pools = [
  {
    name               = "application-node-pool"
    machine_type       = "e2-standard-2"
    min_count          = 1
    max_count          = 2
    disk_size_gb       = 20
    disk_type          = "pd-standard"
    image_type         = "COS_CONTAINERD"
    auto_repair        = true
    auto_upgrade       = true
    initial_node_count = 1
    spot                = true
    service_account    = "gke-node-sa@lab-gke-485602.iam.gserviceaccount.com"
  },
  {
    name               = "worker-node-pool"
    machine_type       = "e2-standard-2"
    min_count          = 1
    max_count          = 2
    disk_size_gb       = 20
    disk_type          = "pd-standard"
    image_type         = "COS_CONTAINERD"
    auto_repair        = true
    auto_upgrade       = true
    initial_node_count = 1
    spot                = true
    service_account    = "gke-node-sa@lab-gke-485602.iam.gserviceaccount.com"
  }
]

node_pools_labels = {
  all = {}
  application-node-pool = {
    "node-role" = "application" # Khớp với file argocd-app.yaml của bạn
  }
  worker-node-pool = {
    "node-role" = "worker"      # Nhãn cho các ứng dụng thông thường
  }
}

node_pools_taints = {
    all = []
    application-node-pool = [
      {
        key    = "node-role"
        value  = "application"
        effect = "PREFER_NO_SCHEDULE" 
      },
    ]
    worker-node-pool = [] # Không để taint để Pod thường có thể tự động nhảy vào
  }

