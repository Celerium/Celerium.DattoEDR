---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: QuarantinedFile
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/Get-DattoEDRQuarantinedFilesCount.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRQuarantinedFilesCount
---

# Get-DattoEDRQuarantinedFilesCount

## SYNOPSIS

Count instances of the model matched by where from the data source

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRQuarantinedFilesCount [[-Where] <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRQuarantinedFilesCount cmdlet invokes the GET method of the /api/QuarantinedFiles/count endpoint (Count instances of the model matched by where from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRQuarantinedFilesCount
```

Returns the result of the /api/QuarantinedFiles/count endpoint

## PARAMETERS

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
  Position: 0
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

Endpoint : GET /api/QuarantinedFiles/count


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/Get-DattoEDRQuarantinedFilesCount.html)
