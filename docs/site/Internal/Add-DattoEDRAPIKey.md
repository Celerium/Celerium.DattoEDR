---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Internal/Add-DattoEDRAPIKey.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PUT
PlatyPS schema version: 2024-05-01
title: Add-DattoEDRAPIKey
---

# Add-DattoEDRAPIKey

## SYNOPSIS

Sets your API token used to authenticate all API calls

## SYNTAX

### AsPlainText (Default)

```
Add-DattoEDRAPIKey [-ApiKey <string>] [<CommonParameters>]
```

### AsSecureString

```
Add-DattoEDRAPIKey -ApiKeySecureString <securestring> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRAPIKey

## DESCRIPTION

The Add-DattoEDRAPIKey cmdlet sets your API token which is used to
authenticate all API calls made to DattoEDR

The token is stored in memory as a SecureString

DattoEDR API tokens can be created in the DattoEDR console
    Admin > Users & Tokens > API Tokens (admins)
    My Settings > API Tokens (all other users)

The token is shown only once and expires one year after it is created.
The token is sent
as the raw value of the Authorization header (no "Bearer " prefix)

Use a token of a user that only has the minimum read-only permissions that are required

## EXAMPLES

### EXAMPLE 1

```powershell
Add-DattoEDRAPIKey
```

Prompts to enter in the API token which will be stored as a SecureString

### EXAMPLE 2

```powershell
Add-DattoEDRAPIKey -ApiKey '12345'
```

Converts the string to a SecureString and stores it in the global variable

### EXAMPLE 3

```powershell
'12345' | Add-DattoEDRAPIKey
```

The API token is passed in from the pipeline

### EXAMPLE 4

```powershell
Add-DattoEDRAPIKey -ApiKeySecureString (Read-Host -AsSecureString)
```

Stores an existing SecureString object

## PARAMETERS

### -ApiKey

Plain text API token

If not defined the cmdlet will prompt you to enter the API token which
will be stored as a SecureString

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: AsPlainText
  Position: Named
  IsRequired: false
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApiKeySecureString

Input a SecureString object containing the API token

```yaml
Type: System.Security.SecureString
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: AsSecureString
  Position: Named
  IsRequired: true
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

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Internal/Add-DattoEDRAPIKey.html)
