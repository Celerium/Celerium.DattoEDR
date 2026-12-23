---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: ScheduledAdminNotification
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsEditor.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRScheduledAdminNotificationsEditor
---

# Get-DattoEDRScheduledAdminNotificationsEditor

## SYNOPSIS

Fetches belongsTo relation editor

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRScheduledAdminNotificationsEditor [-Id] <string> [-Refresh <bool>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRScheduledAdminNotificationsEditor cmdlet invokes the GET method of the /api/ScheduledAdminNotifications/{id}/editor endpoint (Fetches belongsTo relation editor)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRScheduledAdminNotificationsEditor -Id '1234567890'
```

Returns the result of the /api/ScheduledAdminNotifications/{id}/editor endpoint

## PARAMETERS

### -Id

ScheduledAdminNotification id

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

### -Refresh

Defines the refresh value

```yaml
Type: System.Boolean
DefaultValue: False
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

Endpoint : GET /api/ScheduledAdminNotifications/{id}/editor


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsEditor.html)
