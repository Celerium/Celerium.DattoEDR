---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Ada
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Ada/Get-DattoEDRAdaToken.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAdaToken
---

# Get-DattoEDRAdaToken

## SYNOPSIS

Issues a signed JWT for the Ada chatbot sensitiveMetaFields

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAdaToken [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAdaToken cmdlet invokes the GET method of the /api/Ada/token endpoint (Issues a signed JWT for the Ada chatbot sensitiveMetaFields)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAdaToken
```

Returns the result of the /api/Ada/token endpoint

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /api/Ada/token

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Ada/Get-DattoEDRAdaToken.html)
