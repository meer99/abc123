/**
    This Bicep file deploys a new SQL DataBase.
    - The script defines params:
        - location
        - sqlDataBaseName
    - SQL Server resource is of type 'Microsoft.Sql/servers/databases@2022-08-01-preview'.
**/

@description('Specifies the location for resource')
param location string

@description('Specifies the name of SQL DataBase')
param sqlDataBaseName string

@description('Specifies the tags for resources')
param tagDetails object

@description('Specifies the  name of SQL Server')
param sqlServerName string

@description('Specifies the value of max size')
param maxSizeBytes int

@description('Specifies the  BackupStorageRedundancy ')
param requestedBackupStorageRedundancy string

@description('Specifies the value of min capacity')
param minCapacity string

@description('Specifies the  Availibilty Zone')
param availabilityZone string

@description('Specifies the sku for sql database')
param sqlDbSKU object


resource sqlDataBase 'Microsoft.Sql/servers/databases@2022-08-01-preview' = {
  name: '${sqlServerName}/${sqlDataBaseName}'
  location: location
  tags: tagDetails
  sku: sqlDbSKU
  properties: {
    maxSizeBytes: maxSizeBytes
    zoneRedundant: false
    readScale: 'Disabled'
    requestedBackupStorageRedundancy: requestedBackupStorageRedundancy
    minCapacity: json(minCapacity)
    isLedgerOn: false
    availabilityZone: availabilityZone
  }
}

