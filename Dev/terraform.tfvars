rgs = {
  rg1 = {
    name     = "rgforvm"
    location = "westus"
  }

rg2 = {
  name = "rg2"
  location = "centralindia"
}
}

vnets = {
  vnet1 = {
    name                = "vnetforvm"
    location            = "westus"
    resource_group_name = "rgforvm"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    subnet_name          = "frontend_subnet"
    resource_group_name  = "rgforvm"
    virtual_network_name = "vnetforvm"
    address_prefixes     = ["10.0.0.1/24"]
  }
  subnet2 = {
    subnet_name          = "backend_subnet"
    resource_group_name  = "rgforvm"
    virtual_network_name = "vnetforvm"
    address_prefixes     = ["10.0.0.2/24"]
  }
}

pips = {
  pip1 = {
    pipname             = "pip_frontend_nic"
    resource_group_name = "rgforvm"
    location            = "westus"
  }
  pip2 = {
    pipname             = "pip_backend_nic"
    resource_group_name = "rgforvm"
    location            = "westus"
  }
}

nics = {
  nic1 = {
    name                = "frontend_nic"
    location            = "westus"
    resource_group_name = "rgforvm"
  }
  nic2 = {
    name                = "backend_nic"
    location            = "westus"
    resource_group_name = "rgforvm"
  }
}

vms = {
  vm1 = {
    name                 = "frontendvm"
    resource_group_name  = "rgforvm"
    location             = "westus"
    size                 = "Standard_D4_v5"
    admin_username       = "adminuser"
    admin_password       = "Sahithya@123"
    subnet_name          = "frontend_subnet"
    pipname              = "pip_frontend_nic"
    virtual_network_name = "vnetforvm"
  }
  vm2 = {
    name                 = "backendvm"
    resource_group_name  = "rgforvm"
    location             = "westus"
    size                 = "Standard_D4_v5"
    admin_username       = "adminuser"
    admin_password       = "Sahithya@123"
    subnet_name          = "backend_subnet"
    pipname              = "pip_backend_nic"
    virtual_network_name = "vnetforvm"
  }
}





