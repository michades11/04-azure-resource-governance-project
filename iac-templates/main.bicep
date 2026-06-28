// ==============================================================================
// PARAMETERS & VARIABLES
// ==============================================================================
param location string = 'eastus'
param storageAccountName string = 'ctsostoreprodeastusst01'
param developerObjectId string = '8e6dab99-4d2b-4319-b0b2-b6e4314b0b7a'

// Contributor Role Definition ID in Azure
var contributorRoleDefinitionId = 'b24988ac-6180-42a0-ab88-20f7382dd24c'

// ==============================================================================
// 1. PROVISION PRODUCTION STORAGE ACCOUNT WITH GOVERNANCE TAGS
// ==============================================================================
resource storageAccount 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  tags: {
    Environment: 'Production'
    Project: 'ECommerce-Platform'
    Owner: 'DevOps-Team'
    CostCenter: 'CC-9042'
  }
}

// ==============================================================================
// 2. IMPLEMENT SECURITY BOUNDARIES via RBAC (Scoped to this deployment)
// ==============================================================================
resource roleAssignment 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(resourceGroup().id, developerObjectId, contributorRoleDefinitionId)
  properties: {
    principalId: developerObjectId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', contributorRoleDefinitionId)
    principalType: 'User'
  }
}
