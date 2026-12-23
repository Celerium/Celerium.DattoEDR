---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: SuppressionRule
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/Get-DattoEDRSuppressionRules.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRSuppressionRules
---

# Get-DattoEDRSuppressionRules

## SYNOPSIS

Calls the GET method of the /api/SuppressionRules endpoint / Calls the GET method of the /api/SuppressionRules/{id} endpoint

## SYNTAX

### List (Default)

```
Get-DattoEDRSuppressionRules [<CommonParameters>]
```

### ById

```
Get-DattoEDRSuppressionRules [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRSuppressionRulesById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRSuppressionRules cmdlet invokes the GET method of the /api/SuppressionRules endpoint (Calls the /api/SuppressionRules endpoint)

Parameter set [ ById ] - The Get-DattoEDRSuppressionRules cmdlet invokes the GET method of the /api/SuppressionRules/{id} endpoint (Calls the /api/SuppressionRules/{id} endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRSuppressionRules
```

Returns the result of the /api/SuppressionRules endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRSuppressionRules -Id '1234567890'
```

Returns the result of the /api/SuppressionRules/{id} endpoint

## PARAMETERS

### -Id

SuppressionRule id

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

Endpoint : GET /api/SuppressionRules
Endpoint : GET /api/SuppressionRules/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/Get-DattoEDRSuppressionRules.html)
