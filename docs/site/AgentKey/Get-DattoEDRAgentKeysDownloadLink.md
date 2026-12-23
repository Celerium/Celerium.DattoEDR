---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AgentKey
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AgentKey/Get-DattoEDRAgentKeysDownloadLink.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAgentKeysDownloadLink
---

# Get-DattoEDRAgentKeysDownloadLink

## SYNOPSIS

Get link for agent download

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAgentKeysDownloadLink [-LocationId] <string> [-Processor] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAgentKeysDownloadLink cmdlet invokes the GET method of the /api/AgentKeys/downloadLink endpoint (Get link for agent download)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAgentKeysDownloadLink -LocationId '1234567890' -Processor 'Example'
```

Returns the result of the /api/AgentKeys/downloadLink endpoint

## PARAMETERS

### -LocationId

Defines the locationId value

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
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Processor

Defines the processor value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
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

Endpoint : GET /api/AgentKeys/downloadLink

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AgentKey/Get-DattoEDRAgentKeysDownloadLink.html)
