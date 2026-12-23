---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: VsaConfiguration
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/VsaConfiguration/Get-DattoEDRVsaConfigurationDisconnect.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRVsaConfigurationDisconnect
---

# Get-DattoEDRVsaConfigurationDisconnect

## SYNOPSIS

Disconnects VSA integration

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRVsaConfigurationDisconnect [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRVsaConfigurationDisconnect cmdlet invokes the GET method of the /api/VsaConfiguration/disconnect endpoint (Disconnects VSA integration)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRVsaConfigurationDisconnect -WhatIf
```

Shows the GET request to the /api/VsaConfiguration/disconnect endpoint without sending it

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

## OUTPUTS

## NOTES

Endpoint : GET /api/VsaConfiguration/disconnect


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/VsaConfiguration/Get-DattoEDRVsaConfigurationDisconnect.html)
