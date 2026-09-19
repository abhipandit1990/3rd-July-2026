module "resource_group" {
  source = "../../child_modules/azurerm_rg"
  abc    = var.abc

}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../child_modules/azurerm_vnet"
  vnet       = var.vnet
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../child_modules/azurerm_subnet"
  subnet     = var.subnet
}

module "bastion_subnet" {
  depends_on     = [module.subnet]
  source         = "../../child_modules/azurerm_bastion_subnet"
  bastion_subnet = var.bastion_subnet

}

module "pip" {
  depends_on = [module.bastion_subnet]
  source     = "../../child_modules/azurerm_pip"
  pip        = var.pip

}

module "bastion" {
  depends_on = [module.pip]
  source     = "../../child_modules/azurerm_bastion"
  bastion    = var.bastion

  subnet_ids    = module.subnet.bastion_subnet_ids
  public_ip_ids = module.pip.public_ip_ids

}
