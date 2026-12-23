---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: TenantInfo
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/TenantInfo/Get-DattoEDRTenantInfoClientLogoDownloadUrl.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRTenantInfoClientLogoDownloadUrl
---

# Get-DattoEDRTenantInfoClientLogoDownloadUrl

## SYNOPSIS

retrieves client logo download url

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRTenantInfoClientLogoDownloadUrl [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRTenantInfoClientLogoDownloadUrl cmdlet invokes the GET method of the /api/TenantInfo/getClientLogoDownloadUrl endpoint (retrieves client logo download url)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRTenantInfoClientLogoDownloadUrl
```

Returns the result of the /api/TenantInfo/getClientLogoDownloadUrl endpoint

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /api/TenantInfo/getClientLogoDownloadUrl

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/TenantInfo/Get-DattoEDRTenantInfoClientLogoDownloadUrl.html)
