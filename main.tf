module "network" {
  source = "./modules/network"

  resource_group_name = var.resource_group_name
  location = var.location
  vnet_name = var.vnet_name
  nsg_name = var.nsg_name
  subnet_name = var.subnet_name

}

module "compute" {
  source = "./modules/compute"

  resource_group_name = module.network.resource_group_name
  location = module.network.location
  vm_name = var.vm_name
  subnet_id = module.network.subnet_id

  public_ip_name = var.public_ip_name
  admin_username = var.admin_username
  admin_password = var.admin_password
  vnet_name = var.vnet_name

}


