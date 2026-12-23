---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Agent
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsRules.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAgentsRules
---

# Get-DattoEDRAgentsRules

## SYNOPSIS

retrieves rules for agent

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAgentsRules [[-Local] <bool>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAgentsRules cmdlet invokes the GET method of the /api/Agents/rules endpoint (retrieves rules for agent)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAgentsRules
```

Returns the result of the /api/Agents/rules endpoint

## PARAMETERS

### -Local

local field

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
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

## OUTPUTS

## NOTES

Endpoint : GET /api/Agents/rules


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsRules.html)
