output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "vnet_id" {
  value = module.vnet.vnet_id
}

output "storage_account_id" {
  value = module.storage_account.storage_account_id
}

output "acr_login_server" {
  value = module.acr.login_server
}

output "aks_cluster_name" {
  value = module.aks.cluster_name
}

output "jenkins_vm_private_ips" {
  value = module.jenkins_vms.private_ips
}
