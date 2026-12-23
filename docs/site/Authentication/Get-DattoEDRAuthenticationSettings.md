---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Authentication
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationSettings.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAuthenticationSettings
---

# Get-DattoEDRAuthenticationSettings

## SYNOPSIS

retrieves auth client settings

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAuthenticationSettings [[-LoginHint] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAuthenticationSettings cmdlet invokes the GET method of the /api/Authentication/settings endpoint (retrieves auth client settings)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAuthenticationSettings
```

Returns the result of the /api/Authentication/settings endpoint

## PARAMETERS

### -LoginHint

Defines the login_hint value

```yaml
Type: System.String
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

Endpoint : GET /api/Authentication/settings


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationSettings.html)
