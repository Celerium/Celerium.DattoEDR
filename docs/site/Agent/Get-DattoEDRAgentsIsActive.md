---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Agent
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsIsActive.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAgentsIsActive
---

# Get-DattoEDRAgentsIsActive

## SYNOPSIS

Check if agent is alive

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAgentsIsActive [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAgentsIsActive cmdlet invokes the GET method of the /api/Agents/{id}/isActive endpoint (Check if agent is alive)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAgentsIsActive -Id '1234567890'
```

Returns the result of the /api/Agents/{id}/isActive endpoint

## PARAMETERS

### -Id

Agent id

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

Endpoint : GET /api/Agents/{id}/isActive


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsIsActive.html)
