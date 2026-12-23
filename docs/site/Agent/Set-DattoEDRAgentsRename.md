---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Agent
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Agent/Set-DattoEDRAgentsRename.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PATCH
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRAgentsRename
---

# Set-DattoEDRAgentsRename

## SYNOPSIS

Update agent name

## SYNTAX

### __AllParameterSets

```
Set-DattoEDRAgentsRename [-Id] <string> -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Set-DattoEDRAgentsRename cmdlet invokes the PATCH method of the /api/Agents/{id}/rename endpoint (Update agent name)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRAgentsRename -Id '1234567890' -Data @{} -WhatIf
```

Shows the PATCH request to the /api/Agents/{id}/rename endpoint without sending it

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
- active (boolean)
- authorized (boolean)
- data (object)
- dattoAvEnabled (boolean)
- deviceGroupId (string)
- deviceId (string)
- deviceShortId (string)
- dnsSecureEnabled (boolean)
- dnsSecureLastEnabled (string)
- eppData (object)
- heartbeat (string)
- hostname (string)
- id (string)
- ip (string)
- ipPub (string)
- ipstring (string)
- ipstringPub (string)
- isolated (boolean)
- lastAvScanTime (string)
- lastAvScanType (string)
- locationId (string)
- markedForUninstall (boolean)
- markedForUpdate (boolean)
- markedForUpdateOn (string)
- metricsCollection (string)
- monitoredJobFetched (string)
- name (string)
- os (string)
- osLinux (boolean)
- osOsx (boolean)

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

Agent id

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

Endpoint : PATCH /api/Agents/{id}/rename


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Agent/Set-DattoEDRAgentsRename.html)
