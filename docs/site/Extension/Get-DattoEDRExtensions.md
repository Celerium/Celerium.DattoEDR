---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Extension
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Extension/Get-DattoEDRExtensions.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRExtensions
---

# Get-DattoEDRExtensions

## SYNOPSIS

Calls the GET method of the /api/Extensions endpoint / Calls the GET method of the /api/Extensions/{id} endpoint

## SYNTAX

### List (Default)

```
Get-DattoEDRExtensions [<CommonParameters>]
```

### ById

```
Get-DattoEDRExtensions [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRExtensionsById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRExtensions cmdlet invokes the GET method of the /api/Extensions endpoint (Calls the /api/Extensions endpoint)

Parameter set [ ById ] - The Get-DattoEDRExtensions cmdlet invokes the GET method of the /api/Extensions/{id} endpoint (Calls the /api/Extensions/{id} endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRExtensions
```

Returns the result of the /api/Extensions endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRExtensions -Id '1234567890'
```

Returns the result of the /api/Extensions/{id} endpoint

## PARAMETERS

### -Id

Extension id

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

Endpoint : GET /api/Extensions
Endpoint : GET /api/Extensions/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Extension/Get-DattoEDRExtensions.html)
