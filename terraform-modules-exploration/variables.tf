variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "Central India"
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to resources"
  default = {
    project     = "terraform-assignment-2"
    environment = "dev-dummy"
    owner       = "shreya-demo"
  }
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space for the virtual network"
  default     = ["10.10.0.0/16"]
}

variable "aks_subnet_prefix" {
  type        = string
  description = "Subnet CIDR for AKS"
  default     = "10.10.1.0/24"
}

variable "vm_subnet_prefix" {
  type        = string
  description = "Subnet CIDR for Jenkins VMs"
  default     = "10.10.2.0/24"
}

variable "acr_name" {
  type        = string
  description = "Globally unique Azure Container Registry name (alphanumeric only)"
}

variable "storage_account_name" {
  type        = string
  description = "Globally unique Storage Account name (lowercase alphanumeric, 3-24 chars)"
}

variable "aks_cluster_name" {
  type        = string
  description = "Name of the AKS cluster"
}

variable "aks_dns_prefix" {
  type        = string
  description = "DNS prefix for AKS"
}

variable "jenkins_vms" {
  type = map(object({
    vm_size        = string
    admin_username = string
    ssh_public_key = string
    os_disk_size   = optional(number, 30)
  }))
  description = "Map of Jenkins Linux VMs provisioned with for_each"
  default = {
    jenkins-1 = {
      vm_size        = "Standard_B2s"
      admin_username = "azureuser"
      ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBW3EP0OBP8dU0iyUsj6Y4jnYgQkiNNcBmVL/w56E19H your_email@example.com"
      os_disk_size   = 30
    }
    jenkins-2 = {
      vm_size        = "Standard_B2s"
      admin_username = "azureuser"
      ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBW3EP0OBP8dU0iyUsj6Y4jnYgQkiNNcBmVL/w56E19H your_email@example.com"
      os_disk_size   = 30
    }
  }
}
