---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Internal/Add-DattoEDRBaseURI.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PUT
PlatyPS schema version: 2024-05-01
title: Add-DattoEDRBaseURI
---

# Add-DattoEDRBaseURI

## SYNOPSIS

Sets the base URI for the DattoEDR API connection

## SYNTAX

### CustomUri (Default)

```
Add-DattoEDRBaseURI [-BaseURI] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRBaseURI

## DESCRIPTION

The Add-DattoEDRBaseURI cmdlet sets the base URI which is used
to construct the full URI for all API calls

Only the scheme and host of the console URL are kept, the API paths such as
/api/Agents are added by each function

## EXAMPLES

### EXAMPLE 1

```powershell
Add-DattoEDRBaseURI -BaseURI 'https://example.infocyte.com'
```

The base URI will use https://example.infocyte.com

### EXAMPLE 2

```powershell
'https://example.infocyte.com/api' | Add-DattoEDRBaseURI
```

The base URI is passed in from the pipeline and only the scheme & host are kept
https://example.infocyte.com

## PARAMETERS

### -BaseURI

Sets the base URI for the DattoEDR API connection

This is the URL of your DattoEDR console (tenant) and must use https

Example: https://example.infocyte.com

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Internal/Add-DattoEDRBaseURI.html)
