---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: User
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersMetadata.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRUsersMetadata
---

# Get-DattoEDRUsersMetadata

## SYNOPSIS

Fetch user metadata

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRUsersMetadata [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRUsersMetadata cmdlet invokes the GET method of the /api/users/{id}/metadata endpoint (Fetch user metadata)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRUsersMetadata -Id '1234567890'
```

Returns the result of the /api/users/{id}/metadata endpoint

## PARAMETERS

### -Id

UserIdentity id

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

Endpoint : GET /api/users/{id}/metadata


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersMetadata.html)
