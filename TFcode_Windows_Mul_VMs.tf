# Three Windows VM's with public ip addresses
# Same subnet and NSG

resource "azurerm_resource_group" "rg2" {
  name = "windows-rg"
  location = "south india"
  
}

resource "azurerm_virtual_network" "VNET" {
  name = "windows-vnet"
  location = azurerm_resource_group.rg2.location
  resource_group_name = azurerm_resource_group.rg2.name
  address_space = ["10.0.0.0/16"]
  
}

resource "azurerm_subnet" "SUBNET" {
  name = "windows-subnet"
  resource_group_name = azurerm_resource_group.rg2.name
  address_prefixes = ["10.0.1.0/24"]
  virtual_network_name = azurerm_virtual_network.VNET.name
  
}

resource "azurerm_network_security_group" "NSG" {
  name = "windows-nsg"
  location = azurerm_resource_group.rg2.location
  resource_group_name = azurerm_resource_group.rg2.name
  
  security_rule {
    name = "rdp"
    priority = 100
    source_port_range = "*"
    destination_port_range = 3389
    source_address_prefix = "*"
    destination_address_prefix = "*"
    access = "Allow"
    direction = "Inbound"
    protocol = "Tcp"
  }
  
}

resource "azurerm_subnet_network_security_group_association" "subnet_nsg_ass" {
  subnet_id = azurerm_subnet.SUBNET.id
  network_security_group_id = azurerm_network_security_group.NSG.id
  
}

resource "azurerm_public_ip" "PIP" {
  count = 3
  name = "windows_PIP_${count.index+1}"
  allocation_method = "Static"
  ddos_protection_mode = "Disabled"
  location = azurerm_resource_group.rg2.location
  resource_group_name = azurerm_resource_group.rg2.name
  
}

resource "azurerm_network_interface" "NIC" {
  count = 3
  name = "windows-nic_${count.index+1}"
  location = azurerm_resource_group.rg2.location
  resource_group_name = azurerm_resource_group.rg2.name
  ip_configuration {
    name = "public_windows_nic"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.PIP[count.index].id
    subnet_id = azurerm_subnet.SUBNET.id
    
    }
}

resource "azurerm_windows_virtual_machine" "win_vm" {
  count = 3
  name = "windows-vm-${count.index+1}"
  #name = "${count.index+1}-windows-vm"
  resource_group_name = azurerm_resource_group.rg2.name
  location = azurerm_resource_group.rg2.location
  size = "Standard_D2als_v6"
  admin_username = "testuser"
  admin_password = var.vm_password

  network_interface_ids = [azurerm_network_interface.NIC[count.index].id]

  os_disk {
    disk_size_gb = 130
    storage_account_type = "Standard_LRS"
    caching = "ReadWrite"

  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition" # Or "2022-datacenter-g2" / "2025-datacenter-g2"
    version   = "latest"
  }
  
}

output "resource_names" {

  value = {
  public_ip = azurerm_public_ip.PIP[*].name
  vm_name = azurerm_windows_virtual_machine.win_vm[*].name
  nic_name = azurerm_network_interface.NIC[*].name

  }
  
}