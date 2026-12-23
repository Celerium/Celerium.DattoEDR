---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: BmsConfiguration
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationSummaryByAccountTypeName.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRBmsConfigurationSummaryByAccountTypeName
---

# Get-DattoEDRBmsConfigurationSummaryByAccountTypeName

## SYNOPSIS

Calls the GET method of the /api/BmsConfiguration/summaryByAccountTypeName endpoint

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRBmsConfigurationSummaryByAccountTypeName [-AccountTypeName] <string>
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRBmsConfigurationSummaryByAccountTypeName cmdlet invokes the GET method of the /api/BmsConfiguration/summaryByAccountTypeName endpoint (Calls the /api/BmsConfiguration/summaryByAccountTypeName endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRBmsConfigurationSummaryByAccountTypeName -AccountTypeName 'Example'
```

Returns the result of the /api/BmsConfiguration/summaryByAccountTypeName endpoint

## PARAMETERS

### -AccountTypeName

Defines the accountTypeName value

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

Endpoint : GET /api/BmsConfiguration/summaryByAccountTypeName


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationSummaryByAccountTypeName.html)
