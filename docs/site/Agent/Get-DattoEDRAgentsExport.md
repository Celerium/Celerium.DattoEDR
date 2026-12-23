---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Agent
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsExport.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAgentsExport
---

# Get-DattoEDRAgentsExport

## SYNOPSIS

Export device list

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAgentsExport [[-Filter] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAgentsExport cmdlet invokes the GET method of the /api/Agents/export endpoint (Export device list)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAgentsExport
```

Returns the result of the /api/Agents/export endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRAgentsExport -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/Agents/export endpoint

## PARAMETERS

### -Filter

Defines the filter value

```yaml
Type: System.String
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

Endpoint : GET /api/Agents/export


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsExport.html)
