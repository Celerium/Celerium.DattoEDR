---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Report
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Report/Get-DattoEDRReportsDownloadFromS3.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRReportsDownloadFromS3
---

# Get-DattoEDRReportsDownloadFromS3

## SYNOPSIS

downloads CSV data for a report

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRReportsDownloadFromS3 [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRReportsDownloadFromS3 cmdlet invokes the GET method of the /api/Reports/{id}/downloadFromS3 endpoint (downloads CSV data for a report)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRReportsDownloadFromS3 -Id '1234567890'
```

Returns the result of the /api/Reports/{id}/downloadFromS3 endpoint

## PARAMETERS

### -Id

Report id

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

Endpoint : GET /api/Reports/{id}/downloadFromS3


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Report/Get-DattoEDRReportsDownloadFromS3.html)
