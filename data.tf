# data "azurerm_management_group" "mgrp-ckg" {
#   name = "mgrp-ckg" # Die ID der bestehenden Management Group
# }

data "azurerm_management_group" "GS-Nord-AP-NP" {
  name = "GS-Nord-AP-NP" # Die ID der bestehenden Management Group
}

data "azurerm_subscription" "sub-ckg-connectivity" {
  # subscription_id = "fa1dde88-65d8-4054-b6b4-37c9825814f1"
  subscription_id = "de1a7b00-fa31-474e-960e-781ff2da8fa2"
}

data "azurerm_subscription" "sub-ckg-management" {
  #subscription_id = "2b004769-b5f1-49cc-8cfa-059a78b4d182"
  subscription_id = "51c1ff73-9157-4086-8f7b-f3f8bb7bedc4"
}

# data "azurerm_subscription" "sub-ckg-security" {
#   subscription_id = "cf8a504c-c7a0-44f1-9181-87ba363a12c9"
# }

# data "azurerm_subscription" "sub-ckg-sandbox" {
#   subscription_id = "428c5108-b077-4346-b739-25b9d0f98284"
# }

# data "azurerm_subscription" "sub-ckg-cloudscan-main-dev" {
#   subscription_id = "24700377-600f-4243-a9a9-7fab09794bc8"
# }

# data "azurerm_subscription" "sub-ckg-cloudscan-main-prod" {
#   subscription_id = "6b44d2d7-1aa2-4722-9d84-91b53f15aa4e"
# }

# data "azurerm_subscription" "sub-ckg-cloudscan-main-test" {
#   subscription_id = "72b84b89-b344-4bf9-8c43-83aa733f4bf5"
# }

# data "azurerm_subscription" "sub-ckg-cloudscan-sunshine-dev" {
#   subscription_id = "a3107a5e-6a89-4817-b22d-74699fb209c3"
# }

# data "azurerm_subscription" "sub-ckg-cloudscan-sunshine-prod" {
#   subscription_id = "03cb7708-b008-4e51-8e27-dfc607b29996"
# }

# data "azurerm_subscription" "sub-ckg-cloudscan-sunshine-test" {
#   subscription_id = "f565282b-9374-496b-b996-26afe542e7c6"
# }

# data "azurerm_subscription" "sub-ckg-openai" {
#   subscription_id = "a6b4b365-5f8b-4c1b-860e-b2a490b58729"
# }