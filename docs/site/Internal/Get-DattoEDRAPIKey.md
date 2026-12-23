---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Internal/Get-DattoEDRAPIKey.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAPIKey
---

# Get-DattoEDRAPIKey

## SYNOPSIS

Gets the DattoEDR API token

## SYNTAX

### Index (Default)

```
Get-DattoEDRAPIKey [-AsPlainText] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAPIKey cmdlet gets the DattoEDR API token from
the global variable

By default the token is returned as a SecureString

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAPIKey
```

Gets the API token and returns it as a SecureString

### EXAMPLE 2

```powershell
Get-DattoEDRAPIKey -AsPlainText
```

Gets the API token and returns it as plain text

## PARAMETERS

### -AsPlainText

Decrypt and return the API token in plain text

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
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

- [](https://celerium.github.io/Celerium.DattoEDR/site/Internal/Get-DattoEDRAPIKey.html)
