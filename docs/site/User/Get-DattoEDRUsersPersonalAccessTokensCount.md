---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: User
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersPersonalAccessTokensCount.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRUsersPersonalAccessTokensCount
---

# Get-DattoEDRUsersPersonalAccessTokensCount

## SYNOPSIS

Counts personalAccessTokens of UserIdentity

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRUsersPersonalAccessTokensCount [-Id] <string> [-Where <Object>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRUsersPersonalAccessTokensCount cmdlet invokes the GET method of the /api/users/{id}/personalAccessTokens/count endpoint (Counts personalAccessTokens of UserIdentity)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRUsersPersonalAccessTokensCount -Id '1234567890'
```

Returns the result of the /api/users/{id}/personalAccessTokens/count endpoint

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

Endpoint : GET /api/users/{id}/personalAccessTokens/count

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersPersonalAccessTokensCount.html)
