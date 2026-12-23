---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Webhook
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Webhook/Get-DattoEDRWebhooksDecrypted.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRWebhooksDecrypted
---

# Get-DattoEDRWebhooksDecrypted

## SYNOPSIS

Find all instances of Webhook with all columns decrypted

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRWebhooksDecrypted [-Id] <string> [-Where <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRWebhooksDecrypted cmdlet invokes the GET method of the /api/Webhooks/{id}/decrypted endpoint (Find all instances of Webhook with all columns decrypted)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRWebhooksDecrypted -Id '1234567890'
```

Returns the result of the /api/Webhooks/{id}/decrypted endpoint

## PARAMETERS

### -Id

Webhook id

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

### -Where

Defines the where value

```yaml
Type: System.Object
DefaultValue: ''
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

Endpoint : GET /api/Webhooks/{id}/decrypted


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Webhook/Get-DattoEDRWebhooksDecrypted.html)
