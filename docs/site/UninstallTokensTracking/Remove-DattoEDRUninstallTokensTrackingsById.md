---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UninstallTokensTracking
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/Remove-DattoEDRUninstallTokensTrackingsById.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-DattoEDRUninstallTokensTrackingsById
---

# Remove-DattoEDRUninstallTokensTrackingsById

## SYNOPSIS

Delete a model instance by {{id}} from the data source

## SYNTAX

### __AllParameterSets

```
Remove-DattoEDRUninstallTokensTrackingsById [-Id] <string> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Remove-DattoEDRUninstallTokensTrackingsById cmdlet invokes the DELETE method of the /api/UninstallTokensTrackings/{id} endpoint (Delete a model instance by {{id}} from the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-DattoEDRUninstallTokensTrackingsById -Id '1234567890' -WhatIf
```

Shows the DELETE request to the /api/UninstallTokensTrackings/{id} endpoint without sending it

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

### -Id

Model id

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

Endpoint : DELETE /api/UninstallTokensTrackings/{id}

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/Remove-DattoEDRUninstallTokensTrackingsById.html)
