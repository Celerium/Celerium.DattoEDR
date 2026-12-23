---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: RulePublishHistory
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/RulePublishHistory/Get-DattoEDRRulePublishHistoryManifest.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRRulePublishHistoryManifest
---

# Get-DattoEDRRulePublishHistoryManifest

## SYNOPSIS

Calls the GET method of the /api/RulePublishHistory/{id}/getManifest endpoint

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRRulePublishHistoryManifest [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRRulePublishHistoryManifest cmdlet invokes the GET method of the /api/RulePublishHistory/{id}/getManifest endpoint (Calls the /api/RulePublishHistory/{id}/getManifest endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRRulePublishHistoryManifest -Id '1234567890'
```

Returns the result of the /api/RulePublishHistory/{id}/getManifest endpoint

## PARAMETERS

### -Id

RulePublishHistory id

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

Endpoint : GET /api/RulePublishHistory/{id}/getManifest


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/RulePublishHistory/Get-DattoEDRRulePublishHistoryManifest.html)
