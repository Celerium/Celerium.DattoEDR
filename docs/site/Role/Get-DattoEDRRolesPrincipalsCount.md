---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Role
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Role/Get-DattoEDRRolesPrincipalsCount.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRRolesPrincipalsCount
---

# Get-DattoEDRRolesPrincipalsCount

## SYNOPSIS

Counts principals of role

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRRolesPrincipalsCount [-Id] <string> [-Where <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRRolesPrincipalsCount cmdlet invokes the GET method of the /api/roles/{id}/principals/count endpoint (Counts principals of role)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRRolesPrincipalsCount -Id '1234567890'
```

Returns the result of the /api/roles/{id}/principals/count endpoint

## PARAMETERS

### -Id

role id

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

Endpoint : GET /api/roles/{id}/principals/count


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Role/Get-DattoEDRRolesPrincipalsCount.html)
