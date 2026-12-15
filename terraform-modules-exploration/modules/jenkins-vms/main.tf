variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "subnet_id" { type = string }
variable "tags" { type = map(string) }

variable "vms" {
  type = map(object({
    vm_size        = string
    admin_username = string
    ssh_public_key = string
    os_disk_size   = optional(number, 30)
  }))
}

resource "azurerm_network_interface" "jenkins" {
  for_each = var.vms

  name                = "${each.key}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = merge(var.tags, { role = "jenkins", node = each.key })

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "jenkins" {
  for_each = var.vms

  name                            = each.key
  location                        = var.location
  resource_group_name             = var.resource_group_name
  size                            = each.value.vm_size
  admin_username                  = each.value.admin_username
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.jenkins[each.key].id]
  tags                            = merge(var.tags, { role = "jenkins", node = each.key })

  admin_ssh_key {
    username   = each.value.admin_username
    public_key = each.value.ssh_public_key
  }

  custom_data = base64encode(file("${path.root}/scripts/install-jenkins.sh"))

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = each.value.os_disk_size
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}

output "vm_ids" {
  value = { for k, vm in azurerm_linux_virtual_machine.jenkins : k => vm.id }
}

output "private_ips" {
  value = {
    for k, nic in azurerm_network_interface.jenkins : k => nic.private_ip_address
  }
}
