---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UserActionLogs
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UserActionLogs/Get-DattoEDRUserActionLogsExists.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRUserActionLogsExists
---

# Get-DattoEDRUserActionLogsExists

## SYNOPSIS

Check whether a model instance exists in the data source

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRUserActionLogsExists [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRUserActionLogsExists cmdlet invokes the GET method of the /api/UserActionLogs/{id}/exists endpoint (Check whether a model instance exists in the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRUserActionLogsExists -Id '1234567890'
```

Returns the result of the /api/UserActionLogs/{id}/exists endpoint

## PARAMETERS

### -Id

Model id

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

Endpoint : GET /api/UserActionLogs/{id}/exists


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UserActionLogs/Get-DattoEDRUserActionLogsExists.html)
