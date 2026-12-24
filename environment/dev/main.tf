module "resource_group" {
  source = "../../Child/azurerm-resource-group"

  rgs = var.rgs
}

module "virtual_network" {
  source = "../../child/azurerm-virtual-network"
  vnets  = var.vnets

  depends_on = [module.resource_group]
}

module "subnets" {
  source = "../../Child/azurerm-subnet"

  subnets    = var.subnets
  depends_on = [module.virtual_network]
}

module "linux_virtual_machine" {
  source = "../../Child/azurerm-linux-virtual-machine"

  vms        = var.vms
  depends_on = [module.subnets]
}
