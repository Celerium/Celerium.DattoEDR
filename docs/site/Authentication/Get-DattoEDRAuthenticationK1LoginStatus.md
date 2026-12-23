---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Authentication
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1LoginStatus.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAuthenticationK1LoginStatus
---

# Get-DattoEDRAuthenticationK1LoginStatus

## SYNOPSIS

returns true if login with itc is enabled

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAuthenticationK1LoginStatus [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAuthenticationK1LoginStatus cmdlet invokes the GET method of the /api/Authentication/k1LoginStatus endpoint (returns true if login with itc is enabled)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAuthenticationK1LoginStatus
```

Returns the result of the /api/Authentication/k1LoginStatus endpoint

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /api/Authentication/k1LoginStatus


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1LoginStatus.html)
