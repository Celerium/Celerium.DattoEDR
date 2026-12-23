---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Authentication
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1callback.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAuthenticationK1callback
---

# Get-DattoEDRAuthenticationK1callback

## SYNOPSIS

K1 OAuth callback endpoint

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAuthenticationK1callback [-Code] <string> [-State] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAuthenticationK1callback cmdlet invokes the GET method of the /api/Authentication/k1callback endpoint (K1 OAuth callback endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAuthenticationK1callback -Code 'Example' -State 'Example'
```

Returns the result of the /api/Authentication/k1callback endpoint

## PARAMETERS

### -Code

Defines the code value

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

### -State

Defines the state value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

Endpoint : GET /api/Authentication/k1callback


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1callback.html)
