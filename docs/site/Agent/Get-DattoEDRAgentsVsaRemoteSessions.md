---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Agent
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsVsaRemoteSessions.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAgentsVsaRemoteSessions
---

# Get-DattoEDRAgentsVsaRemoteSessions

## SYNOPSIS

Get remote sessions for VSA agent

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAgentsVsaRemoteSessions [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAgentsVsaRemoteSessions cmdlet invokes the GET method of the /api/Agents/{id}/vsaRemoteSessions endpoint (Get remote sessions for VSA agent)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAgentsVsaRemoteSessions -Id '1234567890'
```

Returns the result of the /api/Agents/{id}/vsaRemoteSessions endpoint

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

Endpoint : GET /api/Agents/{id}/vsaRemoteSessions


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsVsaRemoteSessions.html)
