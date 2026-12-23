---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Agent
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsCompatibilityByType.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAgentsCompatibilityByType
---

# Get-DattoEDRAgentsCompatibilityByType

## SYNOPSIS

retrieves compatibility for agent by type

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAgentsCompatibilityByType [-Type] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAgentsCompatibilityByType cmdlet invokes the GET method of the /api/Agents/compatibility/{type} endpoint (retrieves compatibility for agent by type)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAgentsCompatibilityByType -Type 'Example'
```

Returns the result of the /api/Agents/compatibility/{type} endpoint

## PARAMETERS

### -Type

rwd/rollback/dattoav

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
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

Endpoint : GET /api/Agents/compatibility/{type}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsCompatibilityByType.html)
