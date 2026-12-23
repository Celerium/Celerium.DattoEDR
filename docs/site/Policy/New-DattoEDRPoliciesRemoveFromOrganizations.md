---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Policy
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Policy/New-DattoEDRPoliciesRemoveFromOrganizations.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRPoliciesRemoveFromOrganizations
---

# New-DattoEDRPoliciesRemoveFromOrganizations

## SYNOPSIS

removes a policy from multiple organizations

## SYNTAX

### __AllParameterSets

```
New-DattoEDRPoliciesRemoveFromOrganizations [-Data] <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRPoliciesRemoveFromOrganizations cmdlet invokes the POST method of the /api/Policies/removeFromOrganizations endpoint (removes a policy from multiple organizations)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRPoliciesRemoveFromOrganizations -Data @{} -WhatIf
```

Shows the POST request to the /api/Policies/removeFromOrganizations endpoint without sending it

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
- createdOn (string)
- data (object)
- description (string)
- disabled (boolean)
- hash (string)
- id (string)
- isDefault (boolean)
- name (string)
- type (string)
- updatedOn (string)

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

Endpoint : POST /api/Policies/removeFromOrganizations


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Policy/New-DattoEDRPoliciesRemoveFromOrganizations.html)
