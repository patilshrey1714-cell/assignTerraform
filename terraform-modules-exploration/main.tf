resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "vnet" {
  source              = "./modules/vnet"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vnet_name           = "${var.resource_group_name}-vnet"
  address_space       = var.vnet_address_space
  aks_subnet_prefix   = var.aks_subnet_prefix
  vm_subnet_prefix    = var.vm_subnet_prefix
  tags                = var.tags
}

module "storage_account" {
  source               = "./modules/storage-account"
  resource_group_name  = azurerm_resource_group.main.name
  location             = azurerm_resource_group.main.location
  storage_account_name = var.storage_account_name
  tags                 = var.tags
}

module "acr" {
  source              = "./modules/acr"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  acr_name            = var.acr_name
  tags                = var.tags
}

module "aks" {
  source              = "./modules/aks"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  cluster_name        = var.aks_cluster_name
  dns_prefix          = var.aks_dns_prefix
  subnet_id           = module.vnet.aks_subnet_id
  tags                = var.tags
}

module "jenkins_vms" {
  source              = "./modules/jenkins-vms"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  subnet_id           = module.vnet.vm_subnet_id
  vms                 = var.jenkins_vms
  tags                = var.tags
}
