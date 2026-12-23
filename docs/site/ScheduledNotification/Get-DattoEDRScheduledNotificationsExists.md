---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: ScheduledNotification
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/ScheduledNotification/Get-DattoEDRScheduledNotificationsExists.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRScheduledNotificationsExists
---

# Get-DattoEDRScheduledNotificationsExists

## SYNOPSIS

Check whether a model instance exists in the data source

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRScheduledNotificationsExists [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRScheduledNotificationsExists cmdlet invokes the GET method of the /api/ScheduledNotifications/{id}/exists endpoint (Check whether a model instance exists in the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRScheduledNotificationsExists -Id '1234567890'
```

Returns the result of the /api/ScheduledNotifications/{id}/exists endpoint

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

Endpoint : GET /api/ScheduledNotifications/{id}/exists


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/ScheduledNotification/Get-DattoEDRScheduledNotificationsExists.html)
