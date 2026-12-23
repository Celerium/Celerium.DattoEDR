---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: WebhookError
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/WebhookError/Get-DattoEDRWebhookErrorsExtension.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRWebhookErrorsExtension
---

# Get-DattoEDRWebhookErrorsExtension

## SYNOPSIS

Fetches belongsTo relation extension

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRWebhookErrorsExtension [-Id] <string> [-Refresh <bool>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRWebhookErrorsExtension cmdlet invokes the GET method of the /api/WebhookErrors/{id}/extension endpoint (Fetches belongsTo relation extension)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRWebhookErrorsExtension -Id '1234567890'
```

Returns the result of the /api/WebhookErrors/{id}/extension endpoint

## PARAMETERS

### -Id

WebhookError id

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

Endpoint : GET /api/WebhookErrors/{id}/extension


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/WebhookError/Get-DattoEDRWebhookErrorsExtension.html)
