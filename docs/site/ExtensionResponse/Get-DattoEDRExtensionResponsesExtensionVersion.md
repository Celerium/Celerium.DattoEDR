---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: ExtensionResponse
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponse/Get-DattoEDRExtensionResponsesExtensionVersion.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRExtensionResponsesExtensionVersion
---

# Get-DattoEDRExtensionResponsesExtensionVersion

## SYNOPSIS

Fetches belongsTo relation extensionVersion

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRExtensionResponsesExtensionVersion [-Id] <string> [-Refresh <bool>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRExtensionResponsesExtensionVersion cmdlet invokes the GET method of the /api/ExtensionResponses/{id}/extensionVersion endpoint (Fetches belongsTo relation extensionVersion)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRExtensionResponsesExtensionVersion -Id '1234567890'
```

Returns the result of the /api/ExtensionResponses/{id}/extensionVersion endpoint

## PARAMETERS

### -Id

ExtensionResponse id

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

Endpoint : GET /api/ExtensionResponses/{id}/extensionVersion


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponse/Get-DattoEDRExtensionResponsesExtensionVersion.html)
