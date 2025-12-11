variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "nodejs-mysql-rg"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "West US2"
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "nodejs-app-vm"
}

variable "vm_size" {
  description = "Size of the virtual machine"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key file"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
  default = {
    environment = "testing"
    application = "nodejs-mysql"
    createdby   = "terraform"
  }
}
