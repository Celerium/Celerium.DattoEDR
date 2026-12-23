---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Report
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Report/Get-DattoEDRReportsRenderByReportId.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRReportsRenderByReportId
---

# Get-DattoEDRReportsRenderByReportId

## SYNOPSIS

renders report

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRReportsRenderByReportId [-ReportId] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRReportsRenderByReportId cmdlet invokes the GET method of the /api/Reports/render/{reportId} endpoint (renders report)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRReportsRenderByReportId -ReportId '1234567890'
```

Returns the result of the /api/Reports/render/{reportId} endpoint

## PARAMETERS

### -ReportId

Defines the reportId value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Id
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

Endpoint : GET /api/Reports/render/{reportId}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Report/Get-DattoEDRReportsRenderByReportId.html)
