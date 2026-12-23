---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Internal/Test-DattoEDRAPIKey.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Test-DattoEDRAPIKey
---

# Test-DattoEDRAPIKey

## SYNOPSIS

Test the DattoEDR API token

## SYNTAX

### Test (Default)

```
Test-DattoEDRAPIKey [[-BaseUri] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Test-DattoEDRAPIKey cmdlet tests the base URI & API token that
are defined by the Add-DattoEDRBaseURI & Add-DattoEDRAPIKey cmdlets

Helpful when needing to validate general functionality or when using
RMM deployment tools

The test makes a single GET request to the /api/Agents/count endpoint

A 200 status code means the base URI & API token are valid.
A 401 status code means
the API token was not accepted & a 403 status code means the token is valid but is
missing the permission to read agents

## EXAMPLES

### EXAMPLE 1

```powershell
Test-DattoEDRAPIKey
```

Tests the base URI & API token that are defined by the
Add-DattoEDRBaseURI & Add-DattoEDRAPIKey cmdlets

### EXAMPLE 2

```powershell
Test-DattoEDRAPIKey -BaseUri https://myapi.gateway.celerium.org
```

Tests the defined base URI & API token that was defined by
the Add-DattoEDRAPIKey cmdlet

The full test uri in this example is:
    https://myapi.gateway.celerium.org/api/Agents/count

## PARAMETERS

### -BaseUri

Define the base URI for the DattoEDR API connection
using DattoEDR's URI or a custom URI

By default the value used is the one defined by the
Add-DattoEDRBaseURI function

```yaml
Type: System.String
DefaultValue: $DattoEDRModuleBaseUri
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

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Internal/Test-DattoEDRAPIKey.html)
