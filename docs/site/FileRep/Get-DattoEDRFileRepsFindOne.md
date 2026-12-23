---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: FileRep
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/FileRep/Get-DattoEDRFileRepsFindOne.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRFileRepsFindOne
---

# Get-DattoEDRFileRepsFindOne

## SYNOPSIS

Find first instance of the model matched by filter from the data source

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRFileRepsFindOne [[-Filter] <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRFileRepsFindOne cmdlet invokes the GET method of the /api/FileReps/findOne endpoint (Find first instance of the model matched by filter from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRFileRepsFindOne
```

Returns the result of the /api/FileReps/findOne endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRFileRepsFindOne -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/FileReps/findOne endpoint

## PARAMETERS

### -Filter

Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}').
See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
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

Endpoint : GET /api/FileReps/findOne


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/FileRep/Get-DattoEDRFileRepsFindOne.html)
