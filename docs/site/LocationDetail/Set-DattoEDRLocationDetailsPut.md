---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: LocationDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/Set-DattoEDRLocationDetailsPut.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRLocationDetailsPut
---

# Set-DattoEDRLocationDetailsPut

## SYNOPSIS

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

## SYNTAX

### List (Default)

```
Set-DattoEDRLocationDetailsPut -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Set-DattoEDRLocationDetailsPut [-Id] <string> -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRLocationDetailsByIdPut

## DESCRIPTION

Parameter set [ List ] - The Set-DattoEDRLocationDetailsPut cmdlet invokes the PUT method of the /api/LocationDetails endpoint (Replace an existing model instance or insert a new one into the data source)

Parameter set [ ById ] - The Set-DattoEDRLocationDetailsPut cmdlet invokes the PUT method of the /api/LocationDetails/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRLocationDetailsPut -Data @{} -WhatIf
```

Shows the PUT request to the /api/LocationDetails endpoint without sending it

### EXAMPLE 2

```powershell
Set-DattoEDRLocationDetailsPut -Id '1234567890' -Data @{} -WhatIf
```

Shows the PUT request to the /api/LocationDetails/{id} endpoint without sending it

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

Model instance data

Body properties:
- accessibleAddressCount (number)
- activeAgentCount (number)
- agentCount (number)
- alertCount (number)
- avPolicyActive (boolean)
- avPolicyId (string)
- avPolicyName (string)
- createdOn (string)
- data (object)
- defenderPolicyActive (boolean)
- defenderPolicyId (string)
- defenderPolicyName (string)
- deleted (boolean)
- description (string)
- edrPolicyActive (boolean)
- edrPolicyId (string)
- edrPolicyName (string)
- id (string)
- lastScannedOn (string)
- name (string)
- organizationId (string)
- organizationName (string)
- ransomwarePolicyActive (boolean)
- ransomwarePolicyId (string)
- ransomwarePolicyName (string)
- reachableAddressCount (number)
- responsePolicyActive (boolean)
- responsePolicyId (string)
- responsePolicyName (string)
- syncStatus (boolean)

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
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

Model id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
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

Endpoint : PUT /api/LocationDetails
Endpoint : PUT /api/LocationDetails/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/Set-DattoEDRLocationDetailsPut.html)
