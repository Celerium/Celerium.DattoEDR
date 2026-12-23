---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: BoxMemscan
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/Get-DattoEDRBoxMemscansCommentsCount.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRBoxMemscansCommentsCount
---

# Get-DattoEDRBoxMemscansCommentsCount

## SYNOPSIS

Counts comments of BoxMemscan

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRBoxMemscansCommentsCount [-Id] <string> [-Where <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRBoxMemscansCommentsCount cmdlet invokes the GET method of the /api/BoxMemscans/{id}/comments/count endpoint (Counts comments of BoxMemscan)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRBoxMemscansCommentsCount -Id '1234567890'
```

Returns the result of the /api/BoxMemscans/{id}/comments/count endpoint

## PARAMETERS

### -Id

BoxMemscan id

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

Criteria to match model instances
Accepts a hashtable, an object, or a JSON string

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

Endpoint : GET /api/BoxMemscans/{id}/comments/count


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/Get-DattoEDRBoxMemscansCommentsCount.html)
