---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Organization
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Organization/Get-DattoEDROrganizationsSyncByPlatform.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDROrganizationsSyncByPlatform
---

# Get-DattoEDROrganizationsSyncByPlatform

## SYNOPSIS

Platform enum values: rmm, vsa

## SYNTAX

### __AllParameterSets

```
Get-DattoEDROrganizationsSyncByPlatform [-Platform] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDROrganizationsSyncByPlatform cmdlet invokes the GET method of the /api/Organizations/sync/{platform} endpoint (Platform enum values: rmm, vsa)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDROrganizationsSyncByPlatform -Platform 'rmm'
```

Returns the result of the /api/Organizations/sync/{platform} endpoint

## PARAMETERS

### -Platform

Defines the platform value

Allowed values:
'rmm', 'vsa'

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

Endpoint : GET /api/Organizations/sync/{platform}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Organization/Get-DattoEDROrganizationsSyncByPlatform.html)
