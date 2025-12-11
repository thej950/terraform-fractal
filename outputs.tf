output "vm_id" {
  description = "The ID of the virtual machine"
  value       = azurerm_linux_virtual_machine.main.id
}

output "vm_public_ip" {
  description = "Public IP address of the virtual machine"
  value       = azurerm_public_ip.main.ip_address
}

output "vm_private_ip" {
  description = "Private IP address of the virtual machine"
  value       = azurerm_network_interface.main.private_ip_address
}

output "application_url" {
  description = "URL to access the Node.js application"
  value       = "http://${azurerm_public_ip.main.ip_address}"
}

output "database_url" {
  description = "MySQL database connection info"
  value = {
    host     = "localhost"
    port     = 3306
    user     = "nodeuser"
    database = "nodeapp"
  }
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "setup_instructions" {
  description = "Instructions to access the application"
  value       = <<-EOT
    After Terraform completes:
    1. Access the Node.js application at: http://${azurerm_public_ip.main.ip_address}
    2. Test database connection at: http://${azurerm_public_ip.main.ip_address}/api/test
    3. SSH into the VM: ssh -i /path/to/private/key ${var.admin_username}@${azurerm_public_ip.main.ip_address}
    
    MySQL Credentials:
    - Username: nodeuser
    - Password: NodeApp@123
    - Database: nodeapp
    
    Node.js app runs on port 3000 (proxied through Nginx on port 80)
  EOT
}
