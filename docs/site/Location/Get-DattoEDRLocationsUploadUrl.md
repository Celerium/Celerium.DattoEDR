---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Location
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsUploadUrl.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRLocationsUploadUrl
---

# Get-DattoEDRLocationsUploadUrl

## SYNOPSIS

Returns survey upload urls in an array

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRLocationsUploadUrl [[-Filename] <string>] [[-Type] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRLocationsUploadUrl cmdlet invokes the GET method of the /api/Locations/uploadUrl endpoint (Returns survey upload urls in an array)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRLocationsUploadUrl
```

Returns the result of the /api/Locations/uploadUrl endpoint

## PARAMETERS

### -Filename

Defines the filename value

```yaml
Type: System.String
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

### -Type

Defines the type value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

Endpoint : GET /api/Locations/uploadUrl


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsUploadUrl.html)
