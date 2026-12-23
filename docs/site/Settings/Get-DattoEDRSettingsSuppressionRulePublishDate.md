---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Settings
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsSuppressionRulePublishDate.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRSettingsSuppressionRulePublishDate
---

# Get-DattoEDRSettingsSuppressionRulePublishDate

## SYNOPSIS

retrieves the timestamp for when rules were last published

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRSettingsSuppressionRulePublishDate [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRSettingsSuppressionRulePublishDate cmdlet invokes the GET method of the /api/Settings/getSuppressionRulePublishDate endpoint (retrieves the timestamp for when rules were last published)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRSettingsSuppressionRulePublishDate
```

Returns the result of the /api/Settings/getSuppressionRulePublishDate endpoint

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /api/Settings/getSuppressionRulePublishDate


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsSuppressionRulePublishDate.html)
