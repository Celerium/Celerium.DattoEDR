---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Policy
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPolicies.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRPolicies
---

# Get-DattoEDRPolicies

## SYNOPSIS

Calls the GET method of the /api/Policies endpoint / Calls the GET method of the /api/Policies/{id} endpoint

## SYNTAX

### List (Default)

```
Get-DattoEDRPolicies [-Filter <Object>] [<CommonParameters>]
```

### ById

```
Get-DattoEDRPolicies [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRPoliciesById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRPolicies cmdlet invokes the GET method of the /api/Policies endpoint (Calls the /api/Policies endpoint)

Parameter set [ ById ] - The Get-DattoEDRPolicies cmdlet invokes the GET method of the /api/Policies/{id} endpoint (Calls the /api/Policies/{id} endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRPolicies
```

Returns the result of the /api/Policies endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRPolicies -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/Policies endpoint

### EXAMPLE 3

```powershell
Get-DattoEDRPolicies -Id '1234567890'
```

Returns the result of the /api/Policies/{id} endpoint

## PARAMETERS

### -Filter

Defines the filter value

```yaml
Type: System.Object
DefaultValue: ''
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

### -Id

Defines the id value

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

Endpoint : GET /api/Policies
Endpoint : GET /api/Policies/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPolicies.html)
