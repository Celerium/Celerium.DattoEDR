---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Rule
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Rule/Get-DattoEDRRules.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRRules
---

# Get-DattoEDRRules

## SYNOPSIS

Calls the GET method of the /api/Rules endpoint / Calls the GET method of the /api/Rules/{id} endpoint

## SYNTAX

### List (Default)

```
Get-DattoEDRRules [<CommonParameters>]
```

### ById

```
Get-DattoEDRRules [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRRulesById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRRules cmdlet invokes the GET method of the /api/Rules endpoint (Calls the /api/Rules endpoint)

Parameter set [ ById ] - The Get-DattoEDRRules cmdlet invokes the GET method of the /api/Rules/{id} endpoint (Calls the /api/Rules/{id} endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRRules
```

Returns the result of the /api/Rules endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRRules -Id '1234567890'
```

Returns the result of the /api/Rules/{id} endpoint

## PARAMETERS

### -Id

Rule id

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

Endpoint : GET /api/Rules
Endpoint : GET /api/Rules/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Rule/Get-DattoEDRRules.html)
