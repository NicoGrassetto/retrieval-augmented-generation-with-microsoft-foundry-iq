targetScope = 'resourceGroup'

@description('The globally unique Azure AI Search service name.')
param name string

param location string
param tags object

module searchService 'br/public:avm/res/search/search-service:0.12.2' = {
  name: 'search-service'
  params: {
    name: name
    location: location
    tags: tags
    sku: 'basic'
    replicaCount: 1
    partitionCount: 1
    semanticSearch: 'free'
    disableLocalAuth: true
    publicNetworkAccess: 'Enabled'
    enableTelemetry: false
  }
}

output serviceName string = searchService.outputs.name
