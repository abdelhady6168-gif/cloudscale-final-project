locals {
  tags = {
    Project     = "Final"
    StudentName = var.student_name
  }
}

# 1. Resource group: the folder that holds everything
resource "azurerm_resource_group" "rg" {
  name     = "${var.name_prefix}-final-rg"
  location = var.location
  tags     = local.tags
}

# 2. ACR: our private Docker image store
resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "Basic"
  admin_enabled       = false
  tags                = local.tags
}

# 3. AKS: the Kubernetes cluster that runs the app
resource "azurerm_kubernetes_cluster" "aks" {
  name                = "${var.name_prefix}-aks"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  dns_prefix          = "${var.name_prefix}-aks"
  sku_tier            = "Free"
  tags                = local.tags

  default_node_pool {
    name       = "default"
    node_count = var.node_count
    vm_size    = var.vm_size

    upgrade_settings {
      max_surge = "10%"
    }
  }

  identity {
    type = "SystemAssigned"
  }
}

# 4. Let AKS pull images from ACR without any password
resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                            = azurerm_container_registry.acr.id
  role_definition_name             = "AcrPull"
  principal_id                     = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
  skip_service_principal_aad_check = true
}
