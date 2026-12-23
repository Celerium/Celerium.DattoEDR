---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: User
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/User/New-DattoEDRUsersDownloadToken.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRUsersDownloadToken
---

# New-DattoEDRUsersDownloadToken

## SYNOPSIS

Issues a token for this user that can be used for exporting data

## SYNTAX

### __AllParameterSets

```
New-DattoEDRUsersDownloadToken [-Id] <string> -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRUsersDownloadToken cmdlet invokes the POST method of the /api/users/{id}/downloadToken endpoint (Issues a token for this user that can be used for exporting data)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRUsersDownloadToken -Id '1234567890' -Data @{} -WhatIf
```

Shows the POST request to the /api/users/{id}/downloadToken endpoint without sending it

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Data

Defines the request body.
Accepts a hashtable, an object, or a JSON string

required route and allowed method

Body properties:
- challenges (string)
- created (string)
- credentials (string)
- deleted (boolean)
- email (string)
- emailVerified (boolean)
- enabled (boolean)
- excludeK1Enforcement (boolean)
- id (string)
- lastLogin (string)
- lastupdated (string)
- metadata (object)
- oAuthId (string)
- realm (string)
- status (string)
- username (string)
- verificationtoken (string)

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

Endpoint : POST /api/users/{id}/downloadToken

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/User/New-DattoEDRUsersDownloadToken.html)
