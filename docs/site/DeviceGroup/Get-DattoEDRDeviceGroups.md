---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: DeviceGroup
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/DeviceGroup/Get-DattoEDRDeviceGroups.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRDeviceGroups
---

# Get-DattoEDRDeviceGroups

## SYNOPSIS

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

## SYNTAX

### List (Default)

```
Get-DattoEDRDeviceGroups [-Filter <Object>] [-AllResults] [<CommonParameters>]
```

### ById

```
Get-DattoEDRDeviceGroups [-Id] <string> [-Filter <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRDeviceGroupsById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRDeviceGroups cmdlet invokes the GET method of the /api/DeviceGroups endpoint (Find all instances of the model matched by filter from the data source)

Parameter set [ ById ] - The Get-DattoEDRDeviceGroups cmdlet invokes the GET method of the /api/DeviceGroups/{id} endpoint (Find a model instance by {{id}} from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRDeviceGroups
```

Returns the result of the /api/DeviceGroups endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRDeviceGroups -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/DeviceGroups endpoint

### EXAMPLE 3

```powershell
Get-DattoEDRDeviceGroups -AllResults
```

Returns every item from the /api/DeviceGroups endpoint by paging through the results

### EXAMPLE 4

```powershell
Get-DattoEDRDeviceGroups -Id '1234567890'
```

Returns the result of the /api/DeviceGroups/{id} endpoint

### EXAMPLE 5

```powershell
Get-DattoEDRDeviceGroups -Id '1234567890' -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/DeviceGroups/{id} endpoint

## PARAMETERS

### -AllResults

Returns all items from the endpoint by paging through the results

The limit & skip properties of the filter parameter are used to page.
Any other filter property is kept

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Filter

Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}').
See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
Accepts a hashtable, an object, or a JSON string

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Id

Model id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /api/DeviceGroups
Endpoint : GET /api/DeviceGroups/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/DeviceGroup/Get-DattoEDRDeviceGroups.html)
