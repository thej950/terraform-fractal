# Azure Configuration
resource_group_name = "nodejs-mysql-rg"
location            = "West US2"

# VM Configuration
vm_name = "nodejs-app-vm"
vm_size = "Standard_B2s"

# SSH Configuration
admin_username      = "azureuser"
ssh_public_key_path = "~/.ssh/id_rsa.pub"

# Tags
tags = {
  environment = "testing"
  application = "nodejs-mysql"
  createdby   = "terraform"
}
