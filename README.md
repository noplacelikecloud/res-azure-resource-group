# res-azure-resource-group

Generic, organization-wide resource module that provisions a single Azure
Resource Group.

## Usage

```hcl
module "rg" {
  source  = "git::https://github.com/noplacelikecloud/res-azure-resource-group.git?ref=v1.0.0"

  name     = "rg-chatbot-prod"
  location = "westeurope"
  tags = {
    environment = "prod"
    owner       = "platform"
  }
}
```

## Inputs

| Name     | Type          | Default | Description                                |
| -------- | ------------- | ------- | ------------------------------------------ |
| name     | string        | n/a     | Resource group name (1-90 chars).          |
| location | string        | n/a     | Azure region.                              |
| tags     | map(string)   | `{}`    | Tags applied to the resource group.        |

## Outputs

| Name     | Description                |
| -------- | -------------------------- |
| id       | Full Azure resource ID.    |
| name     | Resource group name.       |
| location | Resource group location.   |

## Tests

```bash
terraform init -backend=false
terraform test
```

Tests use `mock_provider "azurerm"` and run plan-only — no Azure
credentials required.
