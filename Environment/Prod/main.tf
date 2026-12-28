module "public_ip" {
  source     = "../../Module/azurerm_public_ip"
  pip        = var.pip
  depends_on = [module.resource_group]
}

module "resource_group" {
  source          = "../../Module/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "subnet" {
  source     = "../../Module/azurerm_subnet_network"
  subnets    = var.subnets
  depends_on = [module.virtual_network]
}

module "virtual_network" {
  source           = "../../Module/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
  depends_on       = [module.resource_group]
}

module "vm" {
  source     = "../../Module/azurerm_virtual_machine"
  vms        = var.vms
  depends_on = [module.resource_group, module.public_ip, module.subnet]
}

module "nsg" {
  source     = "../../Module/azurerm_network_security_group"
  nsg        = var.nsg
  depends_on = [module.resource_group]
}

module "nsg_rule" {
  source     = "../../Module/azurerm_network_security_rule"
  nsg_rule   = var.nsg_rule
  depends_on = [module.nsg]
}

module "nsg_association" {
  source          = "../../Module/azurerm_network_interface_security_group_association"
  nsg_association = var.nsg_association
  depends_on      = [module.vm, module.nsg]
}