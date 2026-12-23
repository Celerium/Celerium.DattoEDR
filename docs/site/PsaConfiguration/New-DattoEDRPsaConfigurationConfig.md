---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: PsaConfiguration
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/New-DattoEDRPsaConfigurationConfig.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRPsaConfigurationConfig
---

# New-DattoEDRPsaConfigurationConfig

## SYNOPSIS

Calls the POST method of the /api/PsaConfiguration/config endpoint

## SYNTAX

### __AllParameterSets

```
New-DattoEDRPsaConfigurationConfig [-Data] <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRPsaConfigurationConfig cmdlet invokes the POST method of the /api/PsaConfiguration/config endpoint (Calls the /api/PsaConfiguration/config endpoint)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRPsaConfigurationConfig -Data @{} -WhatIf
```

Shows the POST request to the /api/PsaConfiguration/config endpoint without sending it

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

Body properties:
- enabled (boolean)
- id (number)
- issueTypeId (string)
- queueId (string)
- secret (string)
- severities (array)
- sourceTypes (array)
- username (string)

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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

Endpoint : POST /api/PsaConfiguration/config


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/New-DattoEDRPsaConfigurationConfig.html)
