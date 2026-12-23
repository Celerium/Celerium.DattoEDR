---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AvSubmission
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AvSubmission/Get-DattoEDRAvSubmissionsUploadUrl.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRAvSubmissionsUploadUrl
---

# Get-DattoEDRAvSubmissionsUploadUrl

## SYNOPSIS

Returns a file upload url

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRAvSubmissionsUploadUrl [[-ExternalID] <string>] [[-Filename] <string>]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRAvSubmissionsUploadUrl cmdlet invokes the GET method of the /api/AvSubmissions/uploadUrl endpoint (Returns a file upload url)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRAvSubmissionsUploadUrl
```

Returns the result of the /api/AvSubmissions/uploadUrl endpoint

## PARAMETERS

### -ExternalID

Defines the externalID value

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

### -Filename

Defines the filename value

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

Endpoint : GET /api/AvSubmissions/uploadUrl


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AvSubmission/Get-DattoEDRAvSubmissionsUploadUrl.html)
