---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UserTaskItemProgress
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UserTaskItemProgress/Get-DattoEDRUserTaskItemProgressesFindOne.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRUserTaskItemProgressesFindOne
---

# Get-DattoEDRUserTaskItemProgressesFindOne

## SYNOPSIS

Find first instance of the model matched by filter from the data source

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRUserTaskItemProgressesFindOne [[-Filter] <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRUserTaskItemProgressesFindOne cmdlet invokes the GET method of the /api/UserTaskItemProgresses/findOne endpoint (Find first instance of the model matched by filter from the data source)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRUserTaskItemProgressesFindOne
```

Returns the result of the /api/UserTaskItemProgresses/findOne endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRUserTaskItemProgressesFindOne -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/UserTaskItemProgresses/findOne endpoint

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

Endpoint : GET /api/UserTaskItemProgresses/findOne


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UserTaskItemProgress/Get-DattoEDRUserTaskItemProgressesFindOne.html)
