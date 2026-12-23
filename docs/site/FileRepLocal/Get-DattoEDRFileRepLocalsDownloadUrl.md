---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: FileRepLocal
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/FileRepLocal/Get-DattoEDRFileRepLocalsDownloadUrl.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRFileRepLocalsDownloadUrl
---

# Get-DattoEDRFileRepLocalsDownloadUrl

## SYNOPSIS

Returns a download url for the file

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRFileRepLocalsDownloadUrl [-Id] <string> [-Type <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRFileRepLocalsDownloadUrl cmdlet invokes the GET method of the /api/FileRepLocals/{id}/downloadUrl endpoint (Returns a download url for the file)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRFileRepLocalsDownloadUrl -Id '1234567890'
```

Returns the result of the /api/FileRepLocals/{id}/downloadUrl endpoint

## PARAMETERS

### -Id

FileRepLocal id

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

### -Type

Defines the type value

```yaml
Type: System.String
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

Endpoint : GET /api/FileRepLocals/{id}/downloadUrl

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/FileRepLocal/Get-DattoEDRFileRepLocalsDownloadUrl.html)
