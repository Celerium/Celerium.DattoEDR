---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Alert
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsRollbackUi.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAlertsRollbackUi
---

# Get-DattoEDRAlertsRollbackUi

## SYNOPSIS

Returns server-computed rollback UI state for a ransomware alert

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAlertsRollbackUi [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAlertsRollbackUi cmdlet invokes the GET method of the /api/Alerts/{id}/rollback-ui endpoint (Returns server-computed rollback UI state for a ransomware alert)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAlertsRollbackUi -Id '1234567890'
```

Returns the result of the /api/Alerts/{id}/rollback-ui endpoint

## PARAMETERS

### -Id

Defines the id value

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

Endpoint : GET /api/Alerts/{id}/rollback-ui


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsRollbackUi.html)
