#!/bin/bash

# ==============================================================================
# 1. DEFINE CORE CONFIGURATION VARIABLES
# ==============================================================================
LOCATION="eastus"
SUBSCRIPTION_ID="959c8133-3755-4246-8b5a-23aa88e14c4d"
PROD_RG="ctso-store-prod-eastus-rg"
DEV_RG="ctso-store-dev-eastus-rg"
STORAGE_NAME="ctsostoreprodeastusst01"

# Target user Object ID to bypass Git Bash hash symbol (#) parsing bugs
ASSIGNEE_ID="8e6dab99-4d2b-4319-b0b2-b6e4314b0b7a"

# ==============================================================================
# 2. PROVISION BOTH ENVIRONMENTS (Task 2)
# ==============================================================================
echo "Creating Production and Development Resource Groups..."
az group create --name $PROD_RG --location $LOCATION
az group create --name $DEV_RG --location $LOCATION

# ==============================================================================
# 3. DEPLOY ASSETS WITH GOVERNANCE TAGS (Tasks 3 & 4)
# ==============================================================================
echo "Deploying production storage account with governance tags..."
az storage account create \
  --name $STORAGE_NAME \
  --resource-group $PROD_RG \
  --location $LOCATION \
  --sku Standard_LRS \
  --tags Environment=Production Project=ECommerce-Platform Owner=DevOps-Team CostCenter=CC-9042

# ==============================================================================
# 4. IMPLEMENT SECURITY BOUNDARIES via RBAC (Task 5)
# ==============================================================================
echo "Applying Role-Based Access Control policies..."

# MSYS_NO_PATHCONV=1 stops Git Bash from converting the forward slash /scope path into a Windows file path
MSYS_NO_PATHCONV=1 az role assignment create \
  --assignee-object-id "$ASSIGNEE_ID" \
  --assignee-principal-type "User" \
  --role "Contributor" \
  --scope "/subscriptions/$SUBSCRIPTION_ID/resourceGroups/$DEV_RG"

echo "=============================================================================="
echo "Deployment and security provisioning sequence completed successfully!"
echo "=============================================================================="