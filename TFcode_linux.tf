resource "azurerm_resource_group" "rg1" {
  name = "test-RG"
  location = "southindia"
  
}

variable "vm_password" {
  type = string
  sensitive = true
  
}

resource "azurerm_virtual_network" "vnet" {
  name = "Public-VNET"
  location = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name
  address_space = ["10.0.0.0/16"]  
}

resource "azurerm_subnet" "subnet" {
  name = "Public-Subnet"
  address_prefixes = ["10.0.1.0/24"]
  virtual_network_name = azurerm_virtual_network.vnet.name
  resource_group_name = azurerm_resource_group.rg1.name
  
}

resource "azurerm_network_security_group" "NSG" {
  name = "Pulic-NSG" 
  location = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

  security_rule {
    name                       = "AllowSSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "Subnet-Nsg" {

  network_security_group_id = azurerm_network_security_group.NSG.id
  subnet_id = azurerm_subnet.subnet.id
  
}

resource "azurerm_public_ip" "PIP" {
  ddos_protection_mode = "Disabled"
  name = "Common-PIP"
  resource_group_name = azurerm_resource_group.rg1.name
  location = azurerm_resource_group.rg1.location
  allocation_method = "Static"
  
}

resource "azurerm_network_interface" "nic" {
  name = "Linux-NIC"
  location = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

ip_configuration {
  name = "Linux-ip-nic"
  subnet_id = azurerm_subnet.subnet.id
  private_ip_address_allocation = "Dynamic"
  public_ip_address_id = azurerm_public_ip.PIP.id
}   

}

resource "azurerm_linux_virtual_machine" "lin-vm" {
 name                       ="Linux-VM1"
 resource_group_name        = azurerm_resource_group.rg1.name
 location                   = azurerm_resource_group.rg1.location
 size                       = "Standard_D2als_v6"
 admin_username             = "testuser"
 admin_password             = var.vm_password
 disable_password_authentication = false

 network_interface_ids = [azurerm_network_interface.nic.id]

 os_disk {
   caching = "ReadWrite"
   storage_account_type = "Standard_LRS"
  disk_size_gb = 30
 }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

output "Public-ip" {
  value = azurerm_public_ip.PIP.ip_address
  
}