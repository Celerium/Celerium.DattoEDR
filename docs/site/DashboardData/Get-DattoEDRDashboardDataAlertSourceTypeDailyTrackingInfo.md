---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: DashboardData
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo
---

# Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo

## SYNOPSIS

get alert source type daily tracking info

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo [[-Filter] <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo cmdlet invokes the GET method of the /api/DashboardData/alertSourceTypeDailyTrackingInfo endpoint (get alert source type daily tracking info)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo
```

Returns the result of the /api/DashboardData/alertSourceTypeDailyTrackingInfo endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/DashboardData/alertSourceTypeDailyTrackingInfo endpoint

## PARAMETERS

### -Filter

Defines the filter value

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

Endpoint : GET /api/DashboardData/alertSourceTypeDailyTrackingInfo


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo.html)
