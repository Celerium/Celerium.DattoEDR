---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: ExtensionGlobalVariable
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariables.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRExtensionGlobalVariables
---

# Get-DattoEDRExtensionGlobalVariables

## SYNOPSIS

Find all instances of global variables with value columns decrypted / Find a model instance by {{id}} from the data source

## SYNTAX

### List (Default)

```
Get-DattoEDRExtensionGlobalVariables [-Filter <Object>] [-AllResults] [<CommonParameters>]
```

### ById

```
Get-DattoEDRExtensionGlobalVariables [-Id] <string> [-Filter <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRExtensionGlobalVariablesById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRExtensionGlobalVariables cmdlet invokes the GET method of the /api/ExtensionGlobalVariables endpoint (Find all instances of global variables with value columns decrypted)

Parameter set [ ById ] - The Get-DattoEDRExtensionGlobalVariables cmdlet invokes the GET method of the /api/ExtensionGlobalVariables/{id} endpoint (Find a model instance by {{id}} from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRExtensionGlobalVariables
```

Returns the result of the /api/ExtensionGlobalVariables endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRExtensionGlobalVariables -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/ExtensionGlobalVariables endpoint

### EXAMPLE 3

```powershell
Get-DattoEDRExtensionGlobalVariables -AllResults
```

Returns every item from the /api/ExtensionGlobalVariables endpoint by paging through the results

### EXAMPLE 4

```powershell
Get-DattoEDRExtensionGlobalVariables -Id '1234567890'
```

Returns the result of the /api/ExtensionGlobalVariables/{id} endpoint

### EXAMPLE 5

```powershell
Get-DattoEDRExtensionGlobalVariables -Id '1234567890' -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/ExtensionGlobalVariables/{id} endpoint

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

Defines the filter value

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

Endpoint : GET /api/ExtensionGlobalVariables
Endpoint : GET /api/ExtensionGlobalVariables/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariables.html)
