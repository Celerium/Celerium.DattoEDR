---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Alert
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsCommentsCount.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAlertsCommentsCount
---

# Get-DattoEDRAlertsCommentsCount

## SYNOPSIS

Counts comments of Alert

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAlertsCommentsCount [-Id] <string> [-Where <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAlertsCommentsCount cmdlet invokes the GET method of the /api/Alerts/{id}/comments/count endpoint (Counts comments of Alert)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAlertsCommentsCount -Id '1234567890'
```

Returns the result of the /api/Alerts/{id}/comments/count endpoint

## PARAMETERS

### -Id

Alert id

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

### -Where

Criteria to match model instances
Accepts a hashtable, an object, or a JSON string

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /api/Alerts/{id}/comments/count


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsCommentsCount.html)
