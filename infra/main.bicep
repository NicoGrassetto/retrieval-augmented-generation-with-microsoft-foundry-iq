targetScope = 'subscription'

@minLength(1)
@maxLength(64)
param environmentName string

@allowed([
  'eastus2'
  'swedencentral'
  'southcentralus'
  'polandcentral'
])
param location string

var environmentSlug = take(replace(toLower(environmentName), '-', ''), 20)
var resourceSuffix = take(uniqueString(subscription().id, environmentName, location), 8)
var resourceGroupName = 'rg-${environmentSlug}-${resourceSuffix}'
var foundryAccountName = 'fa-${environmentSlug}-${resourceSuffix}'
var foundryProjectName = 'rag-course'
var searchServiceName = 'srch-${environmentSlug}-${resourceSuffix}'
var tags = {
  'azd-env-name': environmentName
}

resource resourceGroup 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: resourceGroupName
  location: location
  tags: tags
}

module foundry './modules/foundry.bicep' = {
  name: 'foundry'
  scope: resourceGroup
  params: {
    name: foundryAccountName
    projectName: foundryProjectName
    location: location
    tags: tags
  }
}

module search './modules/search.bicep' = {
  name: 'search'
  scope: resourceGroup
  params: {
    name: searchServiceName
    location: location
    tags: tags
  }
}

output AZURE_RESOURCE_GROUP string = resourceGroup.name
output FOUNDRY_ACCOUNT_NAME string = foundry.outputs.accountName
output FOUNDRY_PROJECT_NAME string = foundry.outputs.projectName
output AZURE_SEARCH_SERVICE_NAME string = search.outputs.serviceName
