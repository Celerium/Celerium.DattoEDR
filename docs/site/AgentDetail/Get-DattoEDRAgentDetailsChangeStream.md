---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AgentDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Get-DattoEDRAgentDetailsChangeStream.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAgentDetailsChangeStream
---

# Get-DattoEDRAgentDetailsChangeStream

## SYNOPSIS

Create a change stream

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAgentDetailsChangeStream [[-Options] <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAgentDetailsChangeStream cmdlet invokes the GET method of the /api/AgentDetails/change-stream endpoint (Create a change stream)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAgentDetailsChangeStream
```

Returns the result of the /api/AgentDetails/change-stream endpoint

## PARAMETERS

### -Options

Defines the options value

```yaml
Type: System.Object
DefaultValue: ''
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

Endpoint : GET /api/AgentDetails/change-stream

This is a streaming endpoint that keeps the connection open and may not return


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Get-DattoEDRAgentDetailsChangeStream.html)
