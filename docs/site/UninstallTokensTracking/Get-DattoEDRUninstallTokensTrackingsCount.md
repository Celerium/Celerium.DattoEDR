---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UninstallTokensTracking
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsCount.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRUninstallTokensTrackingsCount
---

# Get-DattoEDRUninstallTokensTrackingsCount

## SYNOPSIS

Count instances of the model matched by where from the data source

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRUninstallTokensTrackingsCount [[-Where] <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRUninstallTokensTrackingsCount cmdlet invokes the GET method of the /api/UninstallTokensTrackings/count endpoint (Count instances of the model matched by where from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRUninstallTokensTrackingsCount
```

Returns the result of the /api/UninstallTokensTrackings/count endpoint

## PARAMETERS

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

Endpoint : GET /api/UninstallTokensTrackings/count

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsCount.html)
