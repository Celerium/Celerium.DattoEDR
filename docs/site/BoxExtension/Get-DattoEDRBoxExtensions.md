---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: BoxExtension
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/BoxExtension/Get-DattoEDRBoxExtensions.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRBoxExtensions
---

# Get-DattoEDRBoxExtensions

## SYNOPSIS

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

## SYNTAX

### List (Default)

```
Get-DattoEDRBoxExtensions [-Filter <Object>] [-AllResults] [<CommonParameters>]
```

### ById

```
Get-DattoEDRBoxExtensions [-Id] <string> [-Filter <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRBoxExtensionsById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRBoxExtensions cmdlet invokes the GET method of the /api/BoxExtensions endpoint (Find all instances of the model matched by filter from the data source)

Parameter set [ ById ] - The Get-DattoEDRBoxExtensions cmdlet invokes the GET method of the /api/BoxExtensions/{id} endpoint (Find a model instance by {{id}} from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRBoxExtensions
```

Returns the result of the /api/BoxExtensions endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRBoxExtensions -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/BoxExtensions endpoint

### EXAMPLE 3

```powershell
Get-DattoEDRBoxExtensions -AllResults
```

Returns every item from the /api/BoxExtensions endpoint by paging through the results

### EXAMPLE 4

```powershell
Get-DattoEDRBoxExtensions -Id '1234567890'
```

Returns the result of the /api/BoxExtensions/{id} endpoint

### EXAMPLE 5

```powershell
Get-DattoEDRBoxExtensions -Id '1234567890' -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/BoxExtensions/{id} endpoint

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

Endpoint : GET /api/BoxExtensions
Endpoint : GET /api/BoxExtensions/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/BoxExtension/Get-DattoEDRBoxExtensions.html)
