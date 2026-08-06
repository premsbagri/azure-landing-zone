module "azurerm_resource_group" {
  source = "../Child Module/resource_group"
  rgs    = var.rgs
}

module "virtual_network_name" {
  source     = "../Child Module/virtual_network"
  depends_on = [module.azurerm_resource_group]
  vnets      = var.vnets
}

module "subnet" {
  source     = "../Child Module/subnet"
  depends_on = [module.virtual_network_name]
  subnets    = var.subnets
}

module "azurerm_public_ip" {
  source     = "../Child Module/public_ip"
  depends_on = [module.azurerm_resource_group]
  pips       = var.pips
}

module "azurerm_linux_virtual_machine" {
  source     = "../Child Module/Virtual_Machine"
  depends_on = [module.azurerm_public_ip, module.azurerm_resource_group, module.subnet]
  vms        = var.vms
}

