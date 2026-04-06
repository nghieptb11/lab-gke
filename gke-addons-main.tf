resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  namespace  = "argocd"
  version    = var.argocd_version
  create_namespace = true
  # Chế độ HA và tinh chỉnh Resource
  values = [
    file("${path.module}/gke-addons/values/argocd.yaml")
  ]

  # Đảm bảo CRDs được cài đặt trước khi các tài nguyên khác phụ thuộc vào nó
  skip_crds = false 
  depends_on = [module.gke]
}

resource "helm_release" "external-secrets" {
  name       = "external-secrets"
  repository = "https://charts.external-secrets.io"
  chart      = "external-secrets"
  create_namespace = true
  namespace  = "external-secrets"
  version    = var.external_secrets_version
  set = [ {
    name = "installCRDs"
    value = true
  } ]

}