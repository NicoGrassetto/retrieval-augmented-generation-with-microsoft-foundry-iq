targetScope = 'resourceGroup'

@description('The globally unique name of the Microsoft Foundry account.')
param name string

@description('The name of the single Microsoft Foundry project.')
param projectName string

param location string
param tags object

module foundryAccount 'br/public:avm/res/cognitive-services/account:0.18.0' = {
  name: 'foundry-account'
  params: {
    name: name
    kind: 'AIServices'
    sku: 'S0'
    location: location
    customSubDomainName: name
    publicNetworkAccess: 'Enabled'
    restrictOutboundNetworkAccess: false
    disableLocalAuth: true
    allowProjectManagement: true
    enableTelemetry: false
    tags: tags
    deployments: [
      {
        name: 'text-embedding-3-large'
        model: {
          format: 'OpenAI'
          name: 'text-embedding-3-large'
          version: '1'
        }
        sku: {
          name: 'GlobalStandard'
          capacity: 100
        }
      }
      {
        name: 'gpt-5.6-sol'
        model: {
          format: 'OpenAI'
          name: 'gpt-5.6-sol'
          version: '2026-07-09'
        }
        sku: {
          name: 'GlobalStandard'
          capacity: 50
        }
      }
      {
        name: 'gpt-5.4-mini'
        model: {
          format: 'OpenAI'
          name: 'gpt-5.4-mini'
          version: '2026-03-17'
        }
        sku: {
          name: 'GlobalStandard'
          capacity: 200
        }
      }
    ]
  }
}

resource account 'Microsoft.CognitiveServices/accounts@2025-06-01' existing = {
  name: name
}

resource project 'Microsoft.CognitiveServices/accounts/projects@2025-06-01' = {
  parent: account
  name: projectName
  location: location
  tags: tags
  properties: {
    displayName: 'RAG Course Project'
    description: 'Microsoft Foundry project for the retrieval-augmented generation learning environment.'
  }
  dependsOn: [
    foundryAccount
  ]
}

output accountName string = foundryAccount.outputs.name
output projectName string = project.name
