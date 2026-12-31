param appName string

resource plan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'devops-plan'
  location: resourceGroup().location
  sku: {
    name: 'F1'
  }
  properties: {
    reserved: true
  }
}

resource app 'Microsoft.Web/sites@2023-12-01' = {
  name: appName
  location: resourceGroup().location
  kind: 'app,linux'
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'NODE|24-lts'
      appCommandLine: 'npm start'
    }
  }
}