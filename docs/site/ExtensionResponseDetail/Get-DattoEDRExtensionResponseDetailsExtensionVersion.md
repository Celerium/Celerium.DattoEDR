---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: ExtensionResponseDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsExtensionVersion.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRExtensionResponseDetailsExtensionVersion
---

# Get-DattoEDRExtensionResponseDetailsExtensionVersion

## SYNOPSIS

Fetches belongsTo relation extensionVersion

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRExtensionResponseDetailsExtensionVersion [-Id] <string> [-Refresh <bool>]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRExtensionResponseDetailsExtensionVersion cmdlet invokes the GET method of the /api/ExtensionResponseDetails/{id}/extensionVersion endpoint (Fetches belongsTo relation extensionVersion)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRExtensionResponseDetailsExtensionVersion -Id '1234567890'
```

Returns the result of the /api/ExtensionResponseDetails/{id}/extensionVersion endpoint

## PARAMETERS

### -Id

ExtensionResponseDetail id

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
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Refresh

Defines the refresh value

```yaml
Type: System.Boolean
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /api/ExtensionResponseDetails/{id}/extensionVersion


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsExtensionVersion.html)
