resource_group_name  = "rg-shreya-tf-demo-dev"
location             = "Central India"
acr_name             = "acrshreya1901dev8472"
storage_account_name = "stshreya1901dev8472"
aks_cluster_name     = "aks-shreya-tf-demo-dev"
aks_dns_prefix       = "aksshreyadev8472"

tags = {
  project     = "terraform-assignment-2"
  environment = "dev-dummy"
  owner       = "shreya-demo"
}
