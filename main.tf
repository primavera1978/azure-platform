module "management_groups" {
  source       = "git::https://github.com/primavera1978/azure-modules.git//modules/management-groups"
  display_name = "mgrp-${var.company}-platform"
  name         = "mgrp-${var.company}-platform"
  # prarent_management_group_id = data.azurerm_management_group.mgrp-ckg.id
  prarent_management_group_id = data.azurerm_management_group.GS-Nord-AP-NP.id
}

module "management_groups" {
  source                      = "git::https://github.com/primavera1978/azure-modules.git//modules/management-groups"
  display_name                = "mgrp-${var.company}-security"
  name                        = "mgrp-${var.company}-security"
  prarent_management_group_id = "mgrp-${var.company}-platform"
}

module "management_groups" {
  source                      = "git::https://github.com/primavera1978/azure-modules.git//modules/management-groups"
  display_name                = "mgrp-${var.company}-connectivity"
  name                        = "mgrp-${var.company}-connectivity"
  prarent_management_group_id = "mgrp-${var.company}-platform"
  #   subscription_id             = data.azurerm_subscription.sub-ckg-connectivity.subscription_id
}

module "management_groups" {
  source                      = "git::https://github.com/primavera1978/azure-modules.git//modules/management-groups"
  display_name                = "mgrp-${var.company}-management"
  name                        = "mgrp-${var.company}-management"
  prarent_management_group_id = "mgrp-${var.company}-platform"
}

module "management_groups" {
  source                      = "git::https://github.com/primavera1978/azure-modules.git//modules/management-groups"
  display_name                = "mgrp-${var.company}-management"
  name                        = "mgrp-${var.company}-management"
  prarent_management_group_id = "mgrp-${var.company}-platform"
}

# module "management_groups" {
#   source = "git::https://github.com/https://github.com/primavera1978/azure-modules.git//modules/management-groups"

#   root_management_group_id = "mgrp-ckg-cloudscan-sunshine"
#   project                  = "cloudscan"
#   workload                 = "sunshine"
#   environments             = ["dev", "test", "prod"]

#   subscriptions = {
#     dev  = "a3107a5e-6a89-4817-b22d-74699fb209c3"
#     test = "f565282b-9374-496b-b996-26afe542e7c6"
#     prod = "03cb7708-b008-4e51-8e27-dfc607b29996"
#   }
# }

module "rg" {
  source   = "git::https://github.com/primavera1978/azure-modules.git//modules/resource-groups"
  name     = "rg-${var.company}-${var.region}-${var.workload_name}-${var.environment}"
  provider = azurerm.Landing_Zone_Connectivity
  location = var.location
  tags = {
    Project     = "Azure Landing Zone - Platform"
    Workload    = "Storage Account - Platform"
    Environment = "Production"
    Owner       = "IT Infrastructure"
  }
}