---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UninstallTokensTracking
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsFindOne.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRUninstallTokensTrackingsFindOne
---

# Get-DattoEDRUninstallTokensTrackingsFindOne

## SYNOPSIS

Find first instance of the model matched by filter from the data source

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRUninstallTokensTrackingsFindOne [[-Filter] <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRUninstallTokensTrackingsFindOne cmdlet invokes the GET method of the /api/UninstallTokensTrackings/findOne endpoint (Find first instance of the model matched by filter from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRUninstallTokensTrackingsFindOne
```

Returns the result of the /api/UninstallTokensTrackings/findOne endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRUninstallTokensTrackingsFindOne -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/UninstallTokensTrackings/findOne endpoint

## PARAMETERS

### -Filter

Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}').
See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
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

Endpoint : GET /api/UninstallTokensTrackings/findOne

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsFindOne.html)
