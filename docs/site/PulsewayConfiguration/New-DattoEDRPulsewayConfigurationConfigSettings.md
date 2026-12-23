---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: PulsewayConfiguration
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/PulsewayConfiguration/New-DattoEDRPulsewayConfigurationConfigSettings.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRPulsewayConfigurationConfigSettings
---

# New-DattoEDRPulsewayConfigurationConfigSettings

## SYNOPSIS

Save PULSEWAY configuration settings

## SYNTAX

### __AllParameterSets

```
New-DattoEDRPulsewayConfigurationConfigSettings [-Data] <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRPulsewayConfigurationConfigSettings cmdlet invokes the POST method of the /api/PulsewayConfiguration/config/settings endpoint (Save PULSEWAY configuration settings)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRPulsewayConfigurationConfigSettings -Data @{} -WhatIf
```

Shows the POST request to the /api/PulsewayConfiguration/config/settings endpoint without sending it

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
- id (number)
- serverUrl (string)
- severities (array)
- sourceTypes (array)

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

Endpoint : POST /api/PulsewayConfiguration/config/settings


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/PulsewayConfiguration/New-DattoEDRPulsewayConfigurationConfigSettings.html)
