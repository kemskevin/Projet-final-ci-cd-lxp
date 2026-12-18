
# ==========================================
# 1. RESOURCE GROUP
# ==========================================

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
}

# ==========================================
# 2. VIRTUAL NETWORK
# ==========================================

resource "azurerm_virtual_network" "main" {
  name                = "vnet-final-cicd"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

# ==========================================
# 3. SUBNET
# ==========================================

resource "azurerm_subnet" "prod" {
  name                 = "subnet-prod"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.0.1.0/24"]
}

# ==========================================
# 4. PUBLIC IP
# ==========================================

resource "azurerm_public_ip" "main" {
  name                = "pip-final-cicd"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

# ==========================================
# 5. NETWORK SECURITY GROUP
# ==========================================

resource "azurerm_network_security_group" "main" {
  name                = "nsg-final-cicd"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  # Autoriser les connexions SSH
  # depuis les runners GitHub Actions

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "Internet"
    destination_address_prefix = "*"
  }

  # Autoriser l'acces a Flask
  # uniquement depuis notre adresse IP

  security_rule {
    name                       = "Allow-WebApp"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "8080"
    source_address_prefix      = var.client_ip
    destination_address_prefix = "*"
  }
}

# ==========================================
# 6. NETWORK INTERFACE
# ==========================================

resource "azurerm_network_interface" "main" {
  name                = "nic-final-cicd"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.prod.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.main.id
  }
}

# ==========================================
# 7. ASSOCIATION NIC ET NSG
# ==========================================

resource "azurerm_network_interface_security_group_association" "main" {
  network_interface_id      = azurerm_network_interface.main.id
  network_security_group_id = azurerm_network_security_group.main.id
}

# ==========================================
# 8. MACHINE VIRTUELLE DE PRODUCTION
# ==========================================

resource "azurerm_linux_virtual_machine" "prod" {
  name                = var.vm_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  size                = var.vm_size
  admin_username      = var.admin_username

  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.main.id
  ]

  # Authentification SSH

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(pathexpand(var.ssh_public_key_path))
  }

  # Disque systeme

  os_disk {
    name                 = "disk-final-cicd-prod"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = 30
  }

  # Image Ubuntu 22.04 LTS

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  # Attendre l'association du NSG

  depends_on = [
    azurerm_network_interface_security_group_association.main
  ]

  tags = {
    project     = "final-cicd"
    environment = "production"
    managed_by  = "terraform"
  }
}
