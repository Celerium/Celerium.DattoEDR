---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AlertAll
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/New-DattoEDRAlertsAllAgentpolicyassignments.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRAlertsAllAgentpolicyassignments
---

# New-DattoEDRAlertsAllAgentpolicyassignments

## SYNOPSIS

Creates a new instance in agentpolicyassignments of this model

## SYNTAX

### __AllParameterSets

```
New-DattoEDRAlertsAllAgentpolicyassignments [-Id] <string> -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRAlertsAllAgentpolicyassignments cmdlet invokes the POST method of the /api/alertsAll/{id}/agentpolicyassignments endpoint (Creates a new instance in agentpolicyassignments of this model)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRAlertsAllAgentpolicyassignments -Id '1234567890' -Data @{} -WhatIf
```

Shows the POST request to the /api/alertsAll/{id}/agentpolicyassignments endpoint without sending it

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
- agentId (string)
- assignedOn (string)
- assignedTo (string)
- deviceGroupId (string)
- deviceGroupName (string)
- id (string)
- locationId (string)
- policyActive (boolean)
- policyDescription (string)
- policyId (string)
- policyIsDefault (boolean)
- policyName (string)
- policyType (string)
- policyUpdatedOn (string)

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

AlertAll id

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

Endpoint : POST /api/alertsAll/{id}/agentpolicyassignments


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/New-DattoEDRAlertsAllAgentpolicyassignments.html)
