mock_provider "azurerm" {}

variables {
  name     = "rg-unit-test"
  location = "westeurope"
  tags = {
    environment = "test"
  }
}

run "plan_defaults" {
  command = plan

  assert {
    condition     = azurerm_resource_group.this.name == "rg-unit-test"
    error_message = "Resource group name was not propagated from input."
  }

  assert {
    condition     = azurerm_resource_group.this.location == "westeurope"
    error_message = "Resource group location was not propagated from input."
  }

  assert {
    condition     = azurerm_resource_group.this.tags["environment"] == "test"
    error_message = "Tags were not propagated from input."
  }
}

run "plan_with_empty_tags" {
  command = plan

  variables {
    name     = "rg-empty-tags"
    location = "northeurope"
    tags     = {}
  }

  assert {
    condition     = length(azurerm_resource_group.this.tags) == 0
    error_message = "Default tag map should be empty when none provided."
  }
}
