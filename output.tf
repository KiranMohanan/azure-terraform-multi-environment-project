output "resource_group_name" {
value = module.network.resource_group_name
}

output "vm_public_ip" {
value = module.compute.public_ip
}

